import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/data/base_response.dart';

void main() {
  group('BaseResponse', () {
    test('creates BaseResponse with default values', () {
      final response = BaseResponse();

      expect(response.success, false);
      expect(response.message, '');
    });

    test('creates BaseResponse with custom values', () {
      final response = BaseResponse(
        success: true,
        message: 'Operation successful',
      );

      expect(response.success, true);
      expect(response.message, 'Operation successful');
    });
  });
}
