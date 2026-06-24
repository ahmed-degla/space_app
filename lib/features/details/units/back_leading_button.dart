part of '../view.dart';
class _BackLeadingButton extends StatelessWidget {
  const _BackLeadingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pop(),
      overlayColor: WidgetStatePropertyAll(Colors.transparent),

      child: Container(
        width: 44,
        height: 44,
        margin: const EdgeInsets.only(left: 8),
        decoration: BoxDecoration(color: AppColors.red, shape: BoxShape.circle),
        child: UnconstrainedBox(
          child: RotatedBox(
            quarterTurns: 2,
            child: Assets.images.png.arrow.image(width: 20, height: 20),
          ),
        ),
      ),
    );
  }
}
