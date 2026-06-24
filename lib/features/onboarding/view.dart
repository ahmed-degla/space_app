import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../core/colors/app_colors.dart';
import '../../core/routing/app_routing.gr.dart';
import '../../generated/assets/assets.gen.dart';
import '../../widgets/explore_button.dart';


@RoutePage()
class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(child: Assets.images.png.onboarding.image()),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: SafeArea(
              child: ExploreButton(
                text: 'Explore',
                onTap: () => context.replaceRoute(HomeRoute()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

