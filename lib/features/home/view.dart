import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../core/colors/app_colors.dart';
import '../../core/models/planet_model.dart';
import '../../core/routing/app_routing.gr.dart';
import '../../generated/assets/assets.gen.dart';
import '../../widgets/explore_button.dart';
import '../../widgets/heading_widget.dart';
import 'data/planets_data.dart';

part 'units/navigation_button.dart';

part 'units/planet_widget.dart';

part 'units/planet_navigation.dart';

@RoutePage()
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  List<Planet> get planets => PlanetsData.planets;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Explore',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const HeadingWidget(
            title: 'Which planet \nwould you like to explore?',
          ),
          const SizedBox(height: 24),
          _PlanetWidget(
            planets: planets,
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
          ),
          const SizedBox(height: 38),
          _PlanetNavigation(
            planetName: planets[_currentIndex].name,
            onPrevious: _previousPlanet,
            onNext: _nextPlanet,
          ),
          const SizedBox(height: 38),
          SafeArea(
            top: false,
            child: ExploreButton(
              text: 'Explore ${planets[_currentIndex].name}',
              onTap: () {
                context.pushRoute(DetailsRoute(planet: planets[_currentIndex]));
              },
            ),
          ),
        ],
      ),
    );
  }

  void _previousPlanet() {
    if (_currentIndex == 0) return;

    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  void _nextPlanet() {
    if (_currentIndex >= planets.length - 1) return;

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
