import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../infrastructure/repositories/auth_repository.dart';

// Import screens (to be created)
import '../features/auth/login_screen.dart';
import '../features/vehicles/vehicle_list_screen.dart';
import '../features/vehicles/add_vehicle_screen.dart';
import '../features/fuel/add_fuel_entry_screen.dart';
import '../features/maintenance/add_maintenance_screen.dart';
import '../features/dashboard/dashboard_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authStateChangesProvider);

  return GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/dashboard';

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/vehicles',
        builder: (context, state) => const VehicleListScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const AddVehicleScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/fuel/add',
        builder: (context, state) {
          final vehicleId = state.uri.queryParameters['vehicleId'];
          return AddFuelEntryScreen(vehicleId: vehicleId);
        },
      ),
      GoRoute(
        path: '/maintenance/add',
        builder: (context, state) {
          final vehicleId = state.uri.queryParameters['vehicleId'];
          return AddMaintenanceEntryScreen(vehicleId: vehicleId);
        },
      ),
    ],
  );
}
