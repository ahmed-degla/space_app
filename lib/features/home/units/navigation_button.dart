part of '../view.dart';
class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.onTap,
    this.isPrevious = false,
  });

  final VoidCallback onTap;
  final bool isPrevious;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.red,
        ),
        child: UnconstrainedBox(
          child: RotatedBox(
            quarterTurns: isPrevious ? 2 : 0,
            child: Assets.images.png.arrow.image(
              width: 20,
              height: 20,
            ),
          ),
        ),
      ),
    );
  }
}