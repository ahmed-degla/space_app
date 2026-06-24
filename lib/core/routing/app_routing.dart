import 'package:auto_route/auto_route.dart';

import 'app_routing.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'View,Route')
class AppRouter extends RootStackRouter {
  AppRouter._();

  static final AppRouter _instance = AppRouter._();

  static AppRouter get instance => _instance;

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: OnboardingRoute.page,
      path: Pages.onboarding,
      initial: true,
    ),
    AutoRoute(page: HomeRoute.page, path: Pages.home),
    AutoRoute(page: DetailsRoute.page, path: Pages.details),
  ];
}

class Pages {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const details = '/details';
}
