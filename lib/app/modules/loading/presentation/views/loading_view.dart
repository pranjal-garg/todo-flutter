import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:todo_project/app/modules/loading/presentation/widgets/custom_logo.dart';
import 'package:todo_project/app/modules/loading/presentation/widgets/info_card.dart';

import '../controllers/loading_controller.dart';

class LoadingView extends GetView<LoadingController> {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = Get.width;
    double screenHeight = Get.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomLogo(),

              SizedBox(height: screenHeight * 0.06),

              // Main Title
              Text(
                "Waking Up Server",
                style: GoogleFonts.urbanist(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: screenHeight * 0.02),

              // Description
              Text(
                "Our server is hosted on Render's free tier and needs a moment to start up.",
                style: GoogleFonts.urbanist(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: screenHeight * 0.01),

              // Sub description
              Text(
                "This usually takes 30-60 seconds.",
                style: GoogleFonts.urbanist(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: screenHeight * 0.08),

              // Loading Animation or Retry Button
              Obx(() => controller.isLoading.value
                  ? LoadingAnimationWidget.staggeredDotsWave(
                      color: Colors.blue[700]!,
                      size: 50,
                    )
                  : !controller.isServerConnected.value
                      ? ElevatedButton.icon(
                          onPressed: controller.checkServerStatus,
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          label: Text(
                            'Retry Connection',
                            style: GoogleFonts.urbanist(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                      : const SizedBox()),

              SizedBox(height: screenHeight * 0.04),

              // Status Text
              Obx(() => Text(
                    controller.isLoading.value
                        ? "Connecting to server..."
                        : controller.isServerConnected.value
                            ? "Successfully connected to server"
                            : "Unable to connect to server",
                    style: GoogleFonts.urbanist(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: controller.isLoading.value
                          ? Colors.blue[700]
                          : controller.isServerConnected.value
                              ? Colors.green[700]
                              : Colors.red[700],
                    ),
                    textAlign: TextAlign.center,
                  )),

              SizedBox(height: screenHeight * 0.15),

              // Info Card at Bottom
              InfoCard(),
            ],
          ),
        ),
      ),
    );
  }
}
