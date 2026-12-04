import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class TabRow extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double fontSize;

  const TabRow({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
    this.fontSize = 11.5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < tabs.length; i++)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(i),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                tabs[i],
                style: AppTextStyles.tab.copyWith(
                  fontSize: fontSize,
                  fontWeight:
                  i == selectedIndex ? FontWeight.w600 : FontWeight.w400,
                  color: i == selectedIndex
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}