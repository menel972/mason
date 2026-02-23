class Response<T> {
  Response({
    required this.isError,
    required this.data,
    this.exception,
    this.statusCode,
  });

  final bool isError;
  final T? data;
  final Exception? exception;
  final int? statusCode;

  bool get isSuccess => !isError;
}
