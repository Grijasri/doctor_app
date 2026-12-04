import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TimeChips extends StatelessWidget {
  final List<String> times;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const TimeChips({
    super.key,
    required this.times,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < times.length; i++)
          GestureDetector(
            onTap: () => onChanged(i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
              decoration: BoxDecoration(
                color: i == selectedIndex ? AppColors.ink : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                times[i],
                style: AppTextStyles.label.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: i == selectedIndex ? Colors.white : AppColors.textBody,
                ),
              ),
            ),
          ),
      ],
    );
  }
}