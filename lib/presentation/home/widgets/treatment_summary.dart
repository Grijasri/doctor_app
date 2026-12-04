import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../shared/avatar_stack.dart';

class TreatmentSummary extends StatelessWidget {
  final List<String> ongoingAvatars;
  final List<String> followUpAvatars;

  const TreatmentSummary({
    super.key,
    required this.ongoingAvatars,
    required this.followUpAvatars,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _Column(
          dotColor: AppColors.primary,
          count: '8',
          label: 'Ongoing\nTreatments',
          avatars: ongoingAvatars,
          alignEnd: false,
        ),
        _Column(
          dotColor: AppColors.divider,
          count: '4',
          label: 'Awaiting\nFollow up',
          avatars: followUpAvatars,
          alignEnd: true,
        ),
      ],
    );
  }
}

class _Column extends StatelessWidget {
  final Color dotColor;
  final String count;
  final String label;
  final List<String> avatars;
  final bool alignEnd;

  const _Column({
    required this.dotColor,
    required this.count,
    required this.label,
    required this.avatars,
    required this.alignEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(top: 3, right: 4),
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            Text(
              '$count ',
              style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              label,
              textAlign: alignEnd ? TextAlign.right : TextAlign.left,
              style: AppTextStyles.caption.copyWith(fontSize: 9),
            ),
          ],
        ),
        const SizedBox(height: 10),
        AvatarStack(images: avatars, size: 28, overlap: 8),
      ],
    );
  }
}