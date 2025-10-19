import 'package:dartz/dartz.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/modules/loading/data/models/loading_model.dart';

class LoadingDataSource {
  final ApiService apiService;

  LoadingDataSource({required this.apiService});

  Future<Either<Exception, Loading>> checkServer() async {
    try {
      final response = await apiService.get(endpoint: "/health");
      Loading responseData = Loading.fromJson(response.data);
      return Right(responseData);
    } catch (e) {
      return Left(e as Exception);
    }
  }
}
