import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/screen/home_screen/home_screen_controller.dart';
import 'package:patient_flutter/screen/home_screen/widget/doctor_category_section.dart';
import 'package:patient_flutter/screen/home_screen/widget/home_top_area.dart';
import 'package:patient_flutter/screen/home_screen/widget/specialist_categories_grid.dart';
import 'package:patient_flutter/screen/home_screen/widget/today_appointment.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => HomeTopArea(userData: controller.userData.value)),
          const SizedBox(height: 10),
          Expanded(
            child: Obx(
              () => controller.isLoading.value &&
                      controller.appointments.isEmpty &&
                      controller.specialistCategories.isEmpty
                  ? CustomUi.loaderWidget()
                  : !controller.isLoading.value &&
                          controller.appointments.isEmpty &&
                          controller.specialistCategories.isEmpty
                      ? RefreshIndicator(
                          onRefresh: () async => controller
                              .fetchHomePageDataApiCall(resetData: true),
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            // very important!
                            child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height / 1.8,
                                width: double.infinity,
                                child: CustomUi.noData()),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () async => controller
                              .fetchHomePageDataApiCall(resetData: true),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TodayAppointment(
                                    appointments: controller.appointments),
                                SpecialistCategoriesGrid(
                                  specialistCategories:
                                      controller.specialistCategories,
                                  onCategoryTap: (category) {
                                    controller
                                        .onSpecialistsDetailScreenNavigate(
                                            category);
                                  },
                                ),
                                DoctorCategorySection(controller: controller)
                              ],
                            ),
                          ),
                        ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreenCatHeading extends StatelessWidget {
  final String title;

  const HomeScreenCatHeading({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15),
      child: Text(title,
          style: MyTextStyle.montserratSemiBold(
              size: 16, color: ColorRes.battleshipGrey),
          maxLines: 1,
          overflow: TextOverflow.ellipsis),
    );
  }
}
