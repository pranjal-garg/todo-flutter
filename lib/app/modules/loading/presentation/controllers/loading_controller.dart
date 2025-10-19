import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../data/data_sources/loading_data_sources.dart';

class LoadingController extends GetxController {
  final LoadingDataSource dataSource;

  RxBool isLoading = false.obs;
  RxBool isServerConnected = false.obs;
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  LoadingController({required this.dataSource});

  @override
  void onInit() {
    super.onInit();
    checkServerStatus();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> checkServerStatus() async {
    isLoading.toggle();
    final result = await dataSource.checkServer();
    result.fold(
      (error) {
        Get.snackbar("Error", error.toString().replaceAll('Exception: ', ''));
        isLoading.toggle();
      },
      (response) async {
        isServerConnected.toggle();
        isLoading.toggle();
        if (firebaseAuth.currentUser != null) {
          try {
            await firebaseAuth.currentUser?.reload();
            Get.offAllNamed(Routes.DASHBOARD);
          } catch (e) {
            await firebaseAuth.signOut();
            Get.offAllNamed(Routes.LOGIN);
          }
        }
        else
          {
            Get.offAllNamed(Routes.SIGNUP);
          }
      },
    );
  }
}
