part of '../view.dart';
class _PlanetWidget extends StatelessWidget {
  const _PlanetWidget({
    super.key,
    required this.planets,
    required this.controller,
    required this.onPageChanged,
  });

  final List<Planet> planets;
  final PageController controller;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: controller,
        itemCount: planets.length,
        onPageChanged: onPageChanged,
        itemBuilder: (_, index) => planets[index].image,
      ),
    );
  }
}