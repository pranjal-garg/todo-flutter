import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_project/app/modules/dashboard/data/data_sources/dashboard_data_sources.dart';
import 'package:todo_project/app/modules/dashboard/data/models/user_model.dart';
import 'package:todo_project/app/modules/dashboard/presentation/states/dashboard_state.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/add_task_dialog.dart';
import 'package:todo_project/app/routes/app_pages.dart';

class DashboardController extends GetxController {
  final DashboardDataSource dashboardDataSource;
  final DashboardState state;

  DashboardController({required this.dashboardDataSource, required this.state});

  // Text controllers for dialog
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);

  Future<void> getData() async {
    final response = await dashboardDataSource.getData();
    response.fold(
      (error) async {
        state.isDataLoaded.value = false;
        state.isLoading.value = false;
        await Future.delayed(Duration(seconds: 10));
        Get.offAllNamed(Routes.LOGIN);
      },
      (response) {
        state.user.value = response.user ?? UserModel();
        state.tasks.value = response.tasks ?? [];
        calculateStats();
      },
    );
  }

  void calculateStats() {
    state.totalTasks.value = state.tasks.length ?? 0;
    state.completedTasks.value =
        state.tasks.where((task) => task.completed ?? false).length;
    state.pendingTasks.value =
        state.totalTasks.value - state.completedTasks.value;
    state.isDataLoaded.value = true;
    state.isLoading.value = false;
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue[500]!,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  void showAddTaskDialog() {
    titleController.clear();
    descriptionController.clear();
    selectedDate.value = null;
    Get.dialog(AddTaskDialog());
  }

  Future<void> addTask() async {
    String formattedDate = "${selectedDate.value!.day}/${selectedDate.value!.month}/${selectedDate.value!.year}";

    final response = await dashboardDataSource.addTask(
        title: titleController.text,
        description: descriptionController.text,
        dueDate: formattedDate);
    response.fold((error) {}, (task) {
      state.tasks.add(task);
      calculateStats();
    });
    Get.back();
  }

  @override
  void onInit() {
    super.onInit();
    state.isDataLoaded.value = false;
    state.isLoading.value = true;
    getData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
