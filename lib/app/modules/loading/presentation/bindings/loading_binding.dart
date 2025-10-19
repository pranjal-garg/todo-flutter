import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/data/services/dio_interceptors.dart';
import 'package:todo_project/app/modules/loading/data/data_sources/loading_data_sources.dart';

import '../controllers/loading_controller.dart';

class LoadingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoadingController>(
      () => LoadingController(
          dataSource: LoadingDataSource(
        apiService: ApiService(
          dioInterceptors: DioInterceptors(
            connectivity: Connectivity(),
          ),
        ),
      )),
    );
  }
}
