import 'package:dartz/dartz.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/modules/dashboard/data/models/dashboard_model.dart';
import 'package:todo_project/app/modules/dashboard/data/models/task_model.dart';

class DashboardDataSource {
  final ApiService apiService;

  DashboardDataSource({required this.apiService});

  Future<Either<Exception, DashboardResponse>> getData() async {
    try {
      final response = await apiService.get(endpoint: "/api/dashboard");
      DashboardResponse responseData =
          DashboardResponse.fromJson(response.data);
      return Right(responseData);
    } catch (e) {
      return left(e as Exception);
    }
  }

  Future<Either<Exception, TaskModel>> addTask(
      {required String title,
      required String description,
      required String dueDate}) async {
    try {
      final response = await apiService.post(endpoint: "/api/task", data: {
        "title": title,
        "description": description,
        "dueDate": dueDate,
      });
      final responseData = TaskModel.fromJson(response.data);
      return right(responseData);
    } catch (e) {
      return Left(e as Exception);
    }
  }
}
