part of '../view.dart';
class _DetailsContent extends StatelessWidget {
  const _DetailsContent({
    super.key,
    required this.planet,
  });

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ModelSection(planet: planet),

              const SizedBox(height: 36),

              const Text(
                'About',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                planet.about,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 16),

              _PlanetInfoItem(
                title: 'Distance from Sun (km)',
                value: planet.distanceFromSun.toString(),
              ),

              _PlanetInfoItem(
                title: 'Length of Day (hours)',
                value: planet.lengthOfDay.toString(),
              ),

              _PlanetInfoItem(
                title: 'Orbital Period (Earth years)',
                value: planet.orbitalPeriod.toString(),
              ),

              _PlanetInfoItem(
                title: 'Radius (km)',
                value: planet.radius.toString(),
              ),

              _PlanetInfoItem(title: 'Mass (kg)', value: planet.mass),

              _PlanetInfoItem(
                title: 'Gravity (m/s²)',
                value: planet.gravity.toString(),
              ),

              _PlanetInfoItem(
                title: 'Surface Area (km²)',
                value: planet.surfaceArea,
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
