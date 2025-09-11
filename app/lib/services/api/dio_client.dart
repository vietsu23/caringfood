import 'package:dio/dio.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  late Dio dio;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.1.115:5000", 
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    // Thêm interceptor nếu cần
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print("➡️ [REQUEST] ${options.method} ${options.path}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print("✅ [RESPONSE] ${response.statusCode} ${response.data}");
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          print("❌ [ERROR] ${e.message}");
          return handler.next(e);
        },
      ),
    );
  }
}
