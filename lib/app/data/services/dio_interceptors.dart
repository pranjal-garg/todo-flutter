import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';

class DioInterceptors extends Interceptor {
  Logger logger = Logger();
  final Connectivity connectivity;

  DioInterceptors({required this.connectivity});

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    logger.i("Request Sent: ${options.path}");
    final connectivityResult = await connectivity.checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'No internet connection',
        ),
      );
    }
    if (options.path.startsWith("/api")) {
      String? uid = FirebaseAuth.instance.currentUser?.uid;
      options.headers['uid'] = uid;
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d(
        'status code: ${response.statusCode}\nResponse Data: ${response.data}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e(
      'Error Details',
      error: err,
    );
    handler.next(err);
  }
}
