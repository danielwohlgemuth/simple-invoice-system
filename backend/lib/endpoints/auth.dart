import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:backend/data/auth.dart';

class Auth {
  Router get router {
    final router = Router();

    router.post('/login', login);

    return router;
  }

  Future<Response> login(Request request) async {
    final body = await request.readAsString();
    final LoginRequest loginRequest = LoginRequest.fromJsonString(body);

    if (loginRequest.email == 'admin' && loginRequest.password == 'admin') {
      final response = LoginResponse(token: 'token', success: true);
      return Response.ok(response.toString(), headers: {'Content-Type': 'application/json'});
    }

    final response = LoginResponse(success: false, message: 'Invalid credentials');
    return Response.badRequest(body: response.toString(), headers: {'Content-Type': 'application/json'});
  }
}