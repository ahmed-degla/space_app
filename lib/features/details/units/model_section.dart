part of '../view.dart';
class _ModelSection extends StatelessWidget {
  const _ModelSection({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 344,
      child: ModelViewer(
        src: planet.model,
        alt: '3D model of ${planet.name}',
        backgroundColor: AppColors.black,
        autoRotate: true,
        autoPlay: true,
        ar: true,
      ),
    );
  }
}
