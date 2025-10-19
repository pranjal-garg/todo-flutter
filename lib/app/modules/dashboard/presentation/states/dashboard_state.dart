import 'package:get/get.dart';
import 'package:todo_project/app/modules/dashboard/data/models/task_model.dart';
import 'package:todo_project/app/modules/dashboard/data/models/user_model.dart';

class DashboardState extends GetXState {
  RxList<TaskModel> tasks = <TaskModel>[].obs;
  Rx<UserModel> user = UserModel().obs;
  RxBool isLoading = true.obs;
  RxBool isDataLoaded = false.obs;
  RxInt pendingTasks = 0.obs;
  RxInt completedTasks = 0.obs;
  RxInt totalTasks = 0.obs;
}