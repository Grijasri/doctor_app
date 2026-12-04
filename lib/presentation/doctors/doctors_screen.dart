import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock_data.dart';
import '../../data/models/doctor.dart';
import '../shared/bottom_nav_bar.dart';
import '../shared/gradient_background.dart';
import '../shared/icon_circle_button.dart';
import '../shared/tab_row.dart';
import '../home/widgets/doctor_card.dart';
import '../home/widgets/emergency_tile.dart';

class DoctorsScreen extends StatefulWidget {
  final ValueChanged<Doctor>? onOpenDoctor;
  final VoidCallback? onBack;

  const DoctorsScreen({super.key, this.onOpenDoctor, this.onBack});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  int _tabIndex = 0;

  static const double _cell = 189;
  static const double _gap = 4;

  Widget _card(Doctor doctor, {bool swirl = false, double height = _cell}) {
    return SizedBox(
      height: height,
      child: DoctorCard(
        doctor: doctor,
        showSwirl: swirl,
        onTap: () => widget.onOpenDoctor?.call(doctor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(10, 12, 10, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('All Doctors', style: AppTextStyles.display),
                            Row(
                              children: [
                                IconCircleButton(
                                  icon: PhosphorIconsLight.magnifyingGlass,
                                  size: 52,
                                  iconSize: 22,
                                  onTap: () {},
                                ),
                                const SizedBox(width: 6),
                                IconCircleButton(
                                  icon: PhosphorIconsLight.list,
                                  size: 52,
                                  iconSize: 22,
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: TabRow(
                          tabs: MockData.doctorTabs,
                          selectedIndex: _tabIndex,
                          fontSize: 10.5,
                          onChanged: (i) => setState(() => _tabIndex = i),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _card(MockData.marcLee),
                                const SizedBox(height: _gap),
                                _card(MockData.oliviaBennett),
                                const SizedBox(height: _gap),
                                _card(MockData.ethanRoberts),
                              ],
                            ),
                          ),
                          const SizedBox(width: _gap),
                          Expanded(
                            child: Column(
                              children: [
                                _card(
                                  MockData.brentBryant,
                                  swirl: true,
                                  height: _cell * 2 + _gap,
                                ),
                                const SizedBox(height: _gap),
                                const SizedBox(
                                  height: _cell,
                                  child: EmergencyTile(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: BottomNavBar(
                  onCalendarTap: widget.onBack,
                  onAssistantTap: () {},
                  onMapTap: () {},
                  onChatTap: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}