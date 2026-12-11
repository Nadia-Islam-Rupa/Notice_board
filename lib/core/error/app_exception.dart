/// Typed application exceptions for clean error handling across layers.
sealed class AppException implements Exception {
  const AppException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when a network or mock API request fails.
final class NetworkException extends AppException {
  const NetworkException(String message, {this.statusCode, Object? cause})
    : super(message, cause);

  final int? statusCode;
}

/// Thrown when local storage read/write encounters an unrecoverable error.
final class StorageException extends AppException {
  const StorageException(super.message, [super.cause]);
}

/// Thrown when response or asset JSON cannot be parsed.
final class DataParsingException extends AppException {
  const DataParsingException(super.message, [super.cause]);
}
