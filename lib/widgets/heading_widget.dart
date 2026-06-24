import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';
import '../generated/assets/assets.gen.dart';
class HeadingWidget extends StatelessWidget {
  const HeadingWidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Assets.images.png.homeBackground.image(),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          top: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          left: 16,
          right: 16,
          child: Text(
            title,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}
