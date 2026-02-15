import '../data/auth.dart';
import '../services/database.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf.dart';
import 'package:cryptography/cryptography.dart';

class AuthEndpoint {
  final DatabaseService databaseService;

  AuthEndpoint({DatabaseService? databaseService})
    : databaseService = databaseService ?? DatabaseService();

  Router get router {
    final router = Router();

    router.post('/login', login);

    return router;
  }

  Future<Response> login(Request request) async {
    final body = await request.readAsString();
    final LoginRequest loginRequest = LoginRequest.fromJsonString(body);

    final algorithm = Argon2id(
      parallelism: 1,
      memory: 19000,
      iterations: 2,
      hashLength: 32,
    );

    final passwordBytes = loginRequest.password.codeUnits;
    final newSecretKey = await algorithm.deriveKey(
      secretKey: SecretKey(passwordBytes),
      nonce: [],
    );
    final encryptedPassword = await newSecretKey.extractBytes();
    final encryptedPasswordHex = encryptedPassword.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

    final conn = await databaseService.connect();
    final dbResult = await conn.query('CALL authenticate_user(?, ?, ?)', [
      loginRequest.email,
      loginRequest.password,
      encryptedPasswordHex,
    ]);

    if (dbResult.isNotEmpty) {
      final response = LoginResponse(token: 'token', success: true);
      return Response.ok(
        response.toString(),
        headers: {'Content-Type': 'application/json'},
      );
    }

    final response = LoginResponse(message: 'Invalid credentials');
    return Response.unauthorized(
      response.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  }
}
