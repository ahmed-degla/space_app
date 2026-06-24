part of '../view.dart';
class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Text(
      planet.name,
      style: TextStyle(
        color: AppColors.white,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
