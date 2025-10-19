import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:todo_project/app/data/services/dio_interceptors.dart';

class ApiService {
  late final Dio dio;
  Logger logger = Logger();
  DioInterceptors dioInterceptors;

  ApiService({required this.dioInterceptors}) {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://todo-backend-y4fq.onrender.com',
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );
    dio.interceptors.add(dioInterceptors);
  }

  Future<Response> get({
    required String endpoint,
  }) async {
    return await dio.get(
      endpoint,
    );
  }

  Future<Response> post({
    Map<String, dynamic>? data,
    required String endpoint,
  }) async {
    return await dio.post(
      endpoint,
      data: data,
    );
  }
}
