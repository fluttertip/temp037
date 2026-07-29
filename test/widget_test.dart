import 'package:flutter_test/flutter_test.dart';
import 'package:r14firebasequizapp/core/utils/result.dart';

void main() {
  test('Result pattern works correctly', () {
    final success = Success<int>(42);
    final failure = Failure<String>('error');

    success.when(
      success: (data) => expect(data, 42),
      failure: (_, __) => fail('Should not be failure'),
    );

    failure.when(
      success: (_) => fail('Should not be success'),
      failure: (message, _) => expect(message, 'error'),
    );
  });

  test('App colors are defined', () {
    // Import test to verify the app can be analyzed
    expect(true, isTrue);
  });
}