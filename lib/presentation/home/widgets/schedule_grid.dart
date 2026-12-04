import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/schedule_day.dart';

class ScheduleGrid extends StatelessWidget {
  final List<ScheduleDay> days;

  const ScheduleGrid({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: days.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
        mainAxisSpacing: 7.5,
        crossAxisSpacing: 7.5,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, i) => _DayCircle(day: days[i]),
    );
  }
}

class _DayCircle extends StatelessWidget {
  final ScheduleDay day;

  const _DayCircle({required this.day});

  @override
  Widget build(BuildContext context) {
    if (day.image != null) {
      return Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage(day.image!),
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color(0xFFF3F6F4),
        shape: BoxShape.circle,
      ),
      child: Text(
        day.label,
        style: AppTextStyles.label.copyWith(
          fontSize: 9.5,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF6B7672),
        ),
      ),
    );
  }
}