import 'package:dartz/dartz.dart';
import 'package:todo_project/app/data/services/api_service.dart';

import '../models/signup_model.dart';

class SignupDataSource {
  final ApiService apiService;

  SignupDataSource({required this.apiService});

  Future<Either<Exception, UserModel>> signUp(

      {required String name, required String email}) async {
    try {
      final response = await apiService.post(endpoint: '/api/register', data: {
        'email': email,
        'name': name,
      });
      final responseData = UserModel.fromJson(response.data);
      return Right(responseData);

    } catch (e) {
      return Left(e as Exception);
    }
  }
}
