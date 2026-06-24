part of '../view.dart';

class _PlanetNavigation extends StatelessWidget {
  const _PlanetNavigation({
    super.key,
    required this.planetName,
    required this.onPrevious,
    required this.onNext,
  });

  final String planetName;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _NavigationButton(isPrevious: true, onTap: onPrevious),

          const Spacer(),

          Text(
            planetName,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),

          const Spacer(),

          _NavigationButton(onTap: onNext),
        ],
      ),
    );
  }
}
