part of '../view.dart';

class _ModelSection extends StatelessWidget {
  const _ModelSection({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 344,

      // flutter_3d_controller: ^2.3.0 is too advanced
      // i just present simple model
      // i do not have to bring a truck to move a chair
      child: ModelViewer(
        src: planet.model,
        alt: '3D model of ${planet.name}',
        backgroundColor: AppColors.black,
        autoRotate: true,
        autoPlay: true,
        debugLogging: false,
        ar: true,
      ),
    );
  }
}
