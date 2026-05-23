import 'package:flutter_test/flutter_test.dart';
import 'package:novatech_port/core/constants.dart';

void main() {
  test('AppConstants has app name', () {
    expect(AppConstants.appName, isNotEmpty);
  });
}
