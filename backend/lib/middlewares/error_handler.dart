import '../data/base_response.dart';
import '../data/json_exception.dart';
import 'package:shelf/shelf.dart';

Middleware errorHandlerMiddleware() {
  return createMiddleware(
    errorHandler: (Object error, StackTrace stackTrace) async {
      if (error is JsonException) {
        print('Exception: $error');
        print('Stack trace: $stackTrace');
        final response = BaseResponse(message: 'Invalid JSON');
        return Response.badRequest(
          body: response.toString(),
          headers: {'Content-Type': 'application/json'},
        );
      } else {
        Error.throwWithStackTrace(error, stackTrace);
      }
    },
  );
}
