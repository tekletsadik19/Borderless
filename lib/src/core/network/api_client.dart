abstract interface class ApiClient {
  Future<ApiResponse<T>> get<T>(
    Uri path, {
    Map<String, String> headers = const {},
  });

  Future<ApiResponse<T>> post<T>(
    Uri path, {
    Object? body,
    Map<String, String> headers = const {},
  });
}

class ApiResponse<T> {
  const ApiResponse({
    required this.data,
    required this.statusCode,
    required this.correlationId,
  });

  final T data;
  final int statusCode;
  final String correlationId;
}
