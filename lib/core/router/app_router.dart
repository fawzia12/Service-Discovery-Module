import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/service_discovery/screens/explore_services_screen.dart';
import '../../features/service_discovery/screens/service_details_screen.dart';
import '../../features/service_discovery/screens/service_listing_screen.dart';

/// Route paths and helpers for the Service Discovery Module.
abstract final class AppRoutes {
  static const String explore = '/';
  static const String services = '/services';
  static const String serviceDetail = '/service/:id';

  static String serviceDetailPath(String id) => '/service/$id';
}

final rootNavigatorKeyProvider = Provider<GlobalKey<NavigatorState>>(
  (ref) => GlobalKey<NavigatorState>(),
);

final appRouterProvider = Provider<GoRouter>((ref) {
  final navigatorKey = ref.watch(rootNavigatorKeyProvider);

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: AppRoutes.explore,
    routes: [
      GoRoute(
        path: AppRoutes.explore,
        name: 'explore',
        builder: (context, state) => const ExploreServicesScreen(),
      ),
      GoRoute(
        path: AppRoutes.services,
        name: 'services',
        builder: (context, state) {
          final categoryId = state.uri.queryParameters['category'];
          final query = state.uri.queryParameters['q'];
          return ServiceListingScreen(
            initialCategoryId: categoryId,
            initialQuery: query,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.serviceDetail,
        name: 'service-detail',
        builder: (context, state) {
          final serviceId = state.pathParameters['id'] ?? '';
          return ServiceDetailsScreen(serviceId: serviceId);
        },
      ),
    ],
  );
});
