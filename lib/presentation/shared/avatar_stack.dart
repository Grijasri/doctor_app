import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class AvatarStack extends StatelessWidget {
  final List<String> images;
  final double size;
  final double overlap;
  final double borderWidth;

  const AvatarStack({
    super.key,
    required this.images,
    this.size = 28,
    this.overlap = 10,
    this.borderWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    final width = size + (images.length - 1) * (size - overlap);
    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        children: [
          for (int i = 0; i < images.length; i++)
            Positioned(
              left: i * (size - overlap),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.surface,
                    width: borderWidth,
                  ),
                  image: DecorationImage(
                    image: AssetImage(images[i]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}