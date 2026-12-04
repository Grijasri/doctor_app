import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock_data.dart';
import '../shared/bottom_nav_bar.dart';
import '../shared/gradient_background.dart';
import '../shared/icon_circle_button.dart';
import '../shared/tab_row.dart';
import 'widgets/appointment_card.dart';
import 'widgets/category_cards.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onOpenDoctors;

  const HomeScreen({super.key, this.onOpenDoctors});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _HeroBackground(),
            ),
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 12, bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _Header(),
                          const SizedBox(height: 96),
                          const _HeroTitleRow(),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: kCategoryCardHeight,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                              children: [
                                TopDoctorsCard(onTap: widget.onOpenDoctors),
                                const SizedBox(width: 6),
                                const SpecialtyCard(),
                                const SizedBox(width: 6),
                                const EmergencyCard(),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TabRow(
                              tabs: MockData.homeTabs,
                              selectedIndex: _tabIndex,
                              fontSize: 11.5,
                              onChanged: (i) => setState(() => _tabIndex = i),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: AppointmentCard(
                              appointment: MockData.upcoming,
                              onArrowTap: widget.onOpenDoctors,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: BottomNavBar(
                      onCalendarTap: () {},
                      onAssistantTap: () {},
                      onMapTap: widget.onOpenDoctors,
                      onChatTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroBackground extends StatelessWidget {
  const _HeroBackground();

  Widget _blob(double size, List<Color> colors) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: colors),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFCFE2D8),
                    Color(0xFFDCEBE3),
                    Color(0x00F2F7F4),
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: -50,
            top: 90,
            child: _blob(280, const [Color(0xCCFFFFFF), Color(0x00FFFFFF)]),
          ),
          Positioned(
            right: -70,
            top: 30,
            child: _blob(300, const [Color(0x99FFFFFF), Color(0x00FFFFFF)]),
          ),
          Positioned(
            left: 30,
            top: 170,
            child: _blob(220, const [Color(0x66A9CDB9), Color(0x00A9CDB9)]),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Docu verse', style: AppTextStyles.display),
              const SizedBox(height: 8),
              Text(
                'A Curated Collection\nof Stories and Inspiration',
                style: AppTextStyles.caption,
              ),
            ],
          ),
          IconCircleButton(
            icon: PhosphorIconsLight.user,
            size: 56,
            iconSize: 22,
            background: AppColors.glass,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _HeroTitleRow extends StatelessWidget {
  const _HeroTitleRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Health\nUpdates', style: AppTextStyles.display),
          Row(
            children: [
              IconCircleButton(
                icon: PhosphorIconsLight.magnifyingGlass,
                size: 56,
                iconSize: 22,
                background: AppColors.glass,
                onTap: () {},
              ),
              const SizedBox(width: 4),
              IconCircleButton(
                icon: PhosphorIconsLight.bell,
                size: 58,
                iconSize: 24,
                background: AppColors.ink,
                iconColor: Colors.white,
                showDot: true,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}