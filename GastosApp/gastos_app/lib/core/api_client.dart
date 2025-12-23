import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gastos_app/constants/keys.dart';
import 'package:gastos_app/data/models/api_response.dart';

typedef OnAuthFailed = void Function();

class ApiClient {
  final Dio dio;
  OnAuthFailed? onAuthFailed;
  final FlutterSecureStorage secure;

  ApiClient(String baseUrl)
    : dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: Duration(seconds: 5),
          receiveTimeout: Duration(seconds: 5),
        ),
      ),
      secure = const FlutterSecureStorage() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await secure.read(key: Keys.accessToken);
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            onAuthFailed?.call();
            await secure.delete(key: Keys.accessToken);
            await secure.delete(key: Keys.accessUser);
          }
          return handler.next(error);
        },
      ),
    );
  }

  Future<ApiResponse<T>> get<T>(
    String path,
    Map<String, dynamic>? queryParameters,
    T Function(Object? json) fromJsonT,
  ) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);

      final jsonMap = response.data as Map<String, dynamic>;

      return ApiResponse<T>.fromJson(jsonMap, fromJsonT);
    } on DioException catch (e) {
      List<String> errorMessages = ["Error de red o del servidor."];
      if (e.response?.data is Map) {
        final errorResponse = ApiResponse<void>.fromJson(
          e.response!.data as Map<String, dynamic>,
          // ignore: avoid_returning_null_for_void
          (json) => null,
        );
        if (errorResponse.messages.isNotEmpty) {
          errorMessages = errorResponse.messages;
        }
      }

      return ApiResponse<T>(
        data: null,
        success: false,
        messages: errorMessages,
      );
    } catch (e) {
      return ApiResponse<T>(
        data: null,
        success: false,
        messages: ["Error inesperado: ${e.toString()}"],
      );
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String path,
    T Function(Object? json)? fromJsonT,
  ) async {
    try {
      final response = await dio.delete(path);
      final jsonMap = response.data as Map<String, dynamic>;

      if (fromJsonT == null) return ApiResponse.fromJsonNull(jsonMap);
      return ApiResponse.fromJson(jsonMap, fromJsonT);
    } on DioException catch (e) {
      List<String> errorMessages = ["Error de red o del servidor"];
      if (e.response?.data is Map) {
        final errorResponse = ApiResponse<void>.fromJson(
          e.response!.data as Map<String, dynamic>,
          // ignore: avoid_returning_null_for_void
          (json) => null,
        );
        if (errorResponse.messages.isNotEmpty) {
          errorMessages = errorResponse.messages;
        }
      }
      return ApiResponse(data: null, success: false, messages: errorMessages);
    } catch (e) {
      return ApiResponse(
        data: null,
        success: false,
        messages: ["Error inesperado: ${e.toString()}"],
      );
    }
  }

  Future<ApiResponse<T>> post<T>(
    String path,
    Map<String, dynamic> data,
    T Function(Object? json)? fromJsonT,
  ) async {
    try {
      final response = await dio.post(path, data: data);

      final jsonMap = response.data as Map<String, dynamic>;

      if (fromJsonT == null) return ApiResponse.fromJsonNull(jsonMap);

      return ApiResponse<T>.fromJson(jsonMap, fromJsonT);
    } on DioException catch (e) {
      List<String> errorMessages = ["Error de red o del servidor."];
      if (e.response?.data is Map) {
        final errorResponse = ApiResponse<void>.fromJson(
          e.response!.data as Map<String, dynamic>,
          // ignore: avoid_returning_null_for_void
          (json) => null,
        );
        if (errorResponse.messages.isNotEmpty) {
          errorMessages = errorResponse.messages;
        }
      }

      return ApiResponse<T>(
        data: null,
        success: false,
        messages: errorMessages,
      );
    } catch (e) {
      return ApiResponse<T>(
        data: null,
        success: false,
        messages: ["Error inesperado: ${e.toString()}"],
      );
    }
  }

  Future<ApiResponse<T>> put<T>(
    String path,
    Map<String, dynamic> data,
    T Function(Object? json)? fromJsonT,
  ) async {
    try {
      final response = await dio.put(path, data: data);
      final jsonMap = response.data as Map<String, dynamic>;

      if (fromJsonT == null) return ApiResponse.fromJsonNull(jsonMap);
      return ApiResponse<T>.fromJson(jsonMap, fromJsonT);
    } on DioException catch (e) {
      List<String> errorMessages = ["Error de red o del servidor."];
      if (e.response?.data is Map) {
        final errorResponse = ApiResponse<void>.fromJson(
          e.response!.data as Map<String, dynamic>,
          // ignore: avoid_returning_null_for_void
          (json) => null,
        );
        if (errorResponse.messages.isNotEmpty) {
          errorMessages = errorResponse.messages;
        }
      }

      return ApiResponse(data: null, success: false, messages: errorMessages);
    } catch (e) {
      return ApiResponse(
        data: null,
        success: false,
        messages: ["Error inesperado: ${e.toString()}"],
      );
    }
  }

  Future<ApiResponse<T>> patch<T>(
    String path,
    Map<String, dynamic> data,
    T Function(Object? json)? fromJsonT,
  ) async {
    try {
      final response = await dio.patch(path, data: data);
      final jsonMap = response.data as Map<String, dynamic>;

      if (fromJsonT == null) return ApiResponse.fromJsonNull(jsonMap);
      return ApiResponse<T>.fromJson(jsonMap, fromJsonT);
    } on DioException catch (e) {
      List<String> errorMessages = ["Error de red o del servidor."];
      if (e.response?.data is Map) {
        final errorResponse = ApiResponse<void>.fromJson(
          e.response!.data as Map<String, dynamic>,
          // ignore: avoid_returning_null_for_void
          (json) => null,
        );
        if (errorResponse.messages.isNotEmpty) {
          errorMessages = errorResponse.messages;
        }
      }

      return ApiResponse(data: null, success: false, messages: errorMessages);
    } catch (e) {
      return ApiResponse(
        data: null,
        success: false,
        messages: ["Error inesperado: ${e.toString()}"],
      );
    }
  }
}
