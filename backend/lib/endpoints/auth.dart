import '../data/auth.dart';
import '../services/database.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf.dart';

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

    final conn = await databaseService.connect();
    final dbResult = await conn.query(
      'CALL authenticate_user(?, ?)',
      [loginRequest.email, loginRequest.password],
    );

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
