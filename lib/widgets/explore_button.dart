import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';
import '../generated/assets/assets.gen.dart';

class ExploreButton extends StatelessWidget {
  const ExploreButton({
    super.key,
    required this.text,
    required this.onTap,
  });
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      overlayColor:WidgetStatePropertyAll(Colors.transparent),
      child: Container(
        width: double.infinity,
        margin: const .symmetric(horizontal: 16),
        padding: const .symmetric(horizontal: 26, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.red,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Text(
              text,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Assets.images.png.arrow.image(width: 20, height: 20),
          ],
        ),
      ),
    );
  }
}
