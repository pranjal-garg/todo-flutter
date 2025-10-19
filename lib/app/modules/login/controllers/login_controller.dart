import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/data/services/firebaseAuth_service.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FirebaseAuthService firebaseAuthService = FirebaseAuthService();
  final count = 0.obs;

  Future<void> handleLogin() async {
    String email = emailController.text;
    String password = passwordController.text;
    final result = await firebaseAuthService.signIn(email, password);
    result.fold(
      (error) {
        Get.snackbar("Error", error);
      },
      (user) {
        Get.offAllNamed(Routes.DASHBOARD);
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

  void increment() => count.value++;
}
