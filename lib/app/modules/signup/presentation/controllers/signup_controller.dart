import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/data/services/firebaseAuth_service.dart';
import 'package:todo_project/app/modules/signup/data/data_sources/signup_data_sources.dart';
import 'package:todo_project/app/routes/app_pages.dart';

class SignupController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FirebaseAuthService firebaseAuthService = FirebaseAuthService();
  SignupDataSource signupDataSource;

  //TODO: Implement SignupController

  SignupController({required this.signupDataSource});

  Future<void> handleSignUp() async {
    String email = emailController.text;
    String password = passwordController.text;
    String name = nameController.text;
    final result = await firebaseAuthService.signUp(email, password);
    result.fold(
      (error) {
        Get.snackbar("Error", error);
      },
      (user) async {
        final response =
            await signupDataSource.signUp(name: name, email: email);
        response.fold(
          (error) {
            Get.snackbar("Error", error.toString());
          },
          (response) {
            Get.offAllNamed(Routes.DASHBOARD);
          },
        );
      },
    );
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
