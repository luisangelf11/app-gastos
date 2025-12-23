class ApiResponse<T> {
  final T? data;
  final bool success;
  final List<String> messages;

  ApiResponse({this.data, required this.success, required this.messages});

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    final rawData = json['data'] ?? json['Data'];

    final isSuccess = json['success'] ?? json['Success'] ?? false;

    final List<String> parsedMessages =
        (json['messages'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    return ApiResponse<T>(
      data: rawData != null ? fromJsonT(rawData) : null,
      success: isSuccess as bool,
      messages: parsedMessages,
    );
  }

  factory ApiResponse.fromJsonNull(Map<String, dynamic> json) {
    final isSuccess = json['success'] ?? json['Success'] ?? false;

    final List<String> parsedMessages =
        (json['messages'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    return ApiResponse<T>(
      data: null,
      success: isSuccess as bool,
      messages: parsedMessages,
    );
  }
}
