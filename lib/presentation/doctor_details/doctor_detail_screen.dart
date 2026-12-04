import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock_data.dart';
import '../shared/bottom_nav_bar.dart';
import '../shared/gradient_background.dart';
import '../shared/icon_circle_button.dart';
import '../shared/press_scale.dart';
import '../home/widgets/schedule_grid.dart';
import '../home/widgets/time_chips.dart';
import '../home/widgets/treatment_slider.dart';
import '../home/widgets/treatment_summary.dart';

class DoctorDetailScreen extends StatefulWidget {
  final String? doctorId;
  final VoidCallback? onBack;

  const DoctorDetailScreen({super.key, this.doctorId, this.onBack});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  bool _favorite = true;
  int _timeIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 228,
                        child: Stack(
                          children: [
                            Positioned(
                              right: 0,
                              bottom: 0,
                              width: 164,
                              height: 166,
                              child: Image.asset(
                                AppAssets.doctorMain,
                                fit: BoxFit.cover,
                                alignment: Alignment.bottomCenter,
                              ),
                            ),
                            Positioned(
                              left: 14,
                              top: 12,
                              child: IconCircleButton(
                                icon: PhosphorIconsLight.arrowLeft,
                                size: 52,
                                iconSize: 22,
                                onTap: widget.onBack,
                              ),
                            ),
                            Positioned(
                              right: 11,
                              top: 16,
                              child: IconCircleButton(
                                icon: PhosphorIconsBold.dotsThreeVertical,
                                size: 48,
                                iconSize: 20,
                                onTap: () {},
                              ),
                            ),
                            Positioned(
                              left: 8,
                              bottom: 14,
                              child: Text(
                                MockData.detailName,
                                style: AppTextStyles.headline,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(15, 20, 15, 14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      MockData.detailPrice,
                                      style: AppTextStyles.title,
                                    ),
                                    Text(
                                      'Per Session',
                                      style: AppTextStyles.caption
                                          .copyWith(fontSize: 11),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 14),
                                Container(
                                  width: 1,
                                  height: 46,
                                  color: AppColors.divider,
                                ),
                                const SizedBox(width: 14),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      MockData.detailAddress,
                                      style: AppTextStyles.title,
                                    ),
                                    Text(
                                      MockData.detailCity,
                                      style: AppTextStyles.caption
                                          .copyWith(fontSize: 11),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                PressScale(
                                  onTap: () =>
                                      setState(() => _favorite = !_favorite),
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x14000000),
                                          blurRadius: 10,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      _favorite
                                          ? PhosphorIconsFill.heart
                                          : PhosphorIconsLight.heart,
                                      size: 22,
                                      color: _favorite
                                          ? AppColors.heart
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Text('Schedule', style: AppTextStyles.title),
                            const SizedBox(height: 14),
                            const ScheduleGrid(days: MockData.scheduleDays),
                            const SizedBox(height: 16),
                            TimeChips(
                              times: MockData.times,
                              selectedIndex: _timeIndex,
                              onChanged: (i) => setState(() => _timeIndex = i),
                            ),
                            const SizedBox(height: 18),
                            const TreatmentSlider(),
                            const SizedBox(height: 14),
                            const TreatmentSummary(
                              ongoingAvatars: MockData.ongoingAvatars,
                              followUpAvatars: MockData.followUpAvatars,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    NavCircleButton(
                      icon: PhosphorIconsLight.shareNetwork,
                      size: 50,
                      onTap: () {},
                    ),
                    const Spacer(),
                    PressScale(
                      onTap: () {},
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          'Book Appointment',
                          style: AppTextStyles.button,
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    NavCircleButton(
                      icon: PhosphorIconsLight.videoCamera,
                      size: 50,
                      onTap: () {},
                    ),
                    const SizedBox(width: 3),
                    NavCircleButton(
                      icon: PhosphorIconsLight.chatCircleDots,
                      size: 50,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}