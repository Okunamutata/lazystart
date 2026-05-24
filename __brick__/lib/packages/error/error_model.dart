/// A structured API error returned from the backend.
///
/// {@category Core-Api}
final class ApiErrorModel {
  const ApiErrorModel({required this.statusCode, required this.message, this.code});

  final int statusCode;
  final String message;
  final String? code;

  @override
  String toString() => 'ApiErrorModel(statusCode: $statusCode, message: $message, code: $code)';
}
