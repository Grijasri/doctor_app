import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class TreatmentSlider extends StatefulWidget {
  final double initialValue;

  const TreatmentSlider({super.key, this.initialValue = 0.71});

  @override
  State<TreatmentSlider> createState() => _TreatmentSliderState();
}

class _TreatmentSliderState extends State<TreatmentSlider> {
  late double _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final thumbX = width * _value;
        const ticks = 56;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) =>
              setState(() => _value = (d.localPosition.dx / width).clamp(0.0, 1.0)),
          onHorizontalDragUpdate: (d) => setState(
                  () => _value = (_value + d.delta.dx / width).clamp(0.0, 1.0)),
          child: SizedBox(
            height: 78,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  width: thumbX,
                  height: 70,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x00B8E36B),
                          Color(0x30B8E36B),
                          Color(0x00B8E36B),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 34,
                  height: 6,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2F0),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: 34,
                  width: thumbX,
                  height: 6,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      gradient: const LinearGradient(
                        colors: [AppColors.sliderStart, AppColors.sliderEnd],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 46,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      ticks,
                          (i) => Container(
                        width: 1,
                        height: 3,
                        color: i / ticks < _value
                            ? const Color(0xFFC3DC8C)
                            : AppColors.divider,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: thumbX - 0.5,
                  top: 0,
                  width: 1,
                  height: 70,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x00000000),
                          Color(0x22000000),
                          Color(0x00000000),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: thumbX - 10,
                  top: 27,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFD5DCD8),
                        width: 1,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x22000000),
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                          color: AppColors.textSecondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}