import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/data/services/dio_interceptors.dart';
import 'package:todo_project/app/modules/dashboard/data/data_sources/dashboard_data_sources.dart';
import 'package:todo_project/app/modules/dashboard/presentation/states/dashboard_state.dart';

import '../controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(
      () => DashboardController(
        dashboardDataSource: DashboardDataSource(
          apiService: ApiService(
            dioInterceptors: DioInterceptors(
              connectivity: Connectivity(),
            ),
          ),
        ),
        state: DashboardState(),
      ),
    );
  }
}
