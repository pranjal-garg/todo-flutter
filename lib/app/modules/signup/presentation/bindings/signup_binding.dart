import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/data/services/dio_interceptors.dart';
import 'package:todo_project/app/modules/signup/data/data_sources/signup_data_sources.dart';

import '../controllers/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(
      () => SignupController(
          signupDataSource: SignupDataSource(
              apiService: ApiService(
                  dioInterceptors:
                      DioInterceptors(connectivity: Connectivity())))),
    );
  }
}
