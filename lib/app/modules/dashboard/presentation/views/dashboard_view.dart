import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/dashboard_error.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/dashboard_loading.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/empty_task.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/header.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/stat_card.dart';
import 'package:todo_project/app/modules/dashboard/presentation/widgets/task_card.dart';

import '../controllers/dashboard_controller.dart';
import '../widgets/floatingActionButton.dart';

class DashboardView extends GetView<DashboardController> {
  DashboardView({super.key});

  double screenWidth = Get.width;
  double screenHeight = Get.height;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.grey[50],
        body: controller.state.isLoading.value
            ? DashboardLoading()
            : controller.state.isDataLoaded.value
                ? _buildContent()
                : DashboardError(),
        floatingActionButton: !controller.state.isLoading.value &&
                controller.state.isDataLoaded.value
            ? CustomFab(onPressed: controller.showAddTaskDialog)
            : null,
      ),
    );
  }

  Widget _buildContent() {
    double screenWidth = Get.width;
    double screenHeight = Get.height;
    return SafeArea(
      child: Column(
        children: [
          Header(
            name: controller.state.user.value.name ?? "",
          ),
          Expanded(
            child: controller.state.totalTasks.value > 0
                ? buildTasks()
                : buildEmptyTask(),
          ),
        ],
      ),
    );
  }

  Widget buildEmptyTask() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: Get.height * 0.13),
          EmptyTasksWidget(),
        ],
      ),
    );
  }

  Widget buildTasks() {
    return Column(
      children: [
        SizedBox(height: screenHeight * 0.02),
        buildStats(),
        SizedBox(height: screenHeight * 0.02),
        Text(
          "Your Tasks",
          style: GoogleFonts.urbanist(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: screenHeight * 0.01),
        Expanded(
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
            itemCount: controller.state.tasks.length,
            itemBuilder: (context, index) {
              return TaskCard(
                taskModel: controller.state.tasks[index],
              );
            },
          ),
        )
      ],
    );
  }

  Widget buildStats() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => StatCard(
                  label: "Completed",
                  value: controller.state.completedTasks.string,
                )),
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Obx(() => StatCard(
                  label: "Pending",
                  value: controller.state.pendingTasks.string,
                )),
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Obx(() => StatCard(
                  label: "Total",
                  value: controller.state.totalTasks.string,
                )),
          ),
        ],
      ),
    );
  }
}
