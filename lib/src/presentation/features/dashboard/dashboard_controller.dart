import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:collection/collection.dart';
import '../../../domain/models/fuel_entry.dart';
import '../../../domain/models/maintenance.dart';
import '../fuel/fuel_controller.dart';
import '../maintenance/maintenance_controller.dart';
import '../vehicles/vehicle_controller.dart';

part 'dashboard_controller.g.dart';

class DashboardStats {
  final double totalExpensesMonth;
  final double fuelExpensesMonth;
  final double maintenanceExpensesMonth;
  final Map<String, double> fuelLitersPerMonth; // Month key (e.g. "2024-06")
  final Map<String, double> fuelAmountPerMonth;
  final List<Maintenance> recentMaintenance;

  DashboardStats({
    required this.totalExpensesMonth,
    required this.fuelExpensesMonth,
    required this.maintenanceExpensesMonth,
    required this.fuelLitersPerMonth,
    required this.fuelAmountPerMonth,
    required this.recentMaintenance,
  });
}

@riverpod
class DashboardController extends _$DashboardController {
  @override
  AsyncValue<DashboardStats> build() {
    final fuelEntries = ref.watch(allFuelEntriesProvider).valueOrNull ?? [];
    final maintenanceEntries = ref.watch(allMaintenanceEntriesProvider).valueOrNull ?? [];
    
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);

    // Current month expenses
    final fuelThisMonth = fuelEntries
        .where((e) => e.date.isAfter(firstDayOfMonth))
        .fold(0.0, (sum, e) => sum + e.amount);
    
    final maintenanceThisMonth = maintenanceEntries
        .where((e) => e.date.isAfter(firstDayOfMonth))
        .fold(0.0, (sum, e) => sum + e.amount);

    // Group fuel by month for charts
    final fuelByMonth = groupBy(fuelEntries, (FuelEntry e) => "${e.date.year}-${e.date.month.toString().padLeft(2, '0')}");
    final litersPerMonth = <String, double>{};
    final amountPerMonth = <String, double>{};
    
    fuelByMonth.forEach((month, entries) {
      litersPerMonth[month] = entries.fold(0.0, (sum, e) => sum + e.liters);
      amountPerMonth[month] = entries.fold(0.0, (sum, e) => sum + e.amount);
    });

    return AsyncValue.data(DashboardStats(
      totalExpensesMonth: fuelThisMonth + maintenanceThisMonth,
      fuelExpensesMonth: fuelThisMonth,
      maintenanceExpensesMonth: maintenanceThisMonth,
      fuelLitersPerMonth: litersPerMonth,
      fuelAmountPerMonth: amountPerMonth,
      recentMaintenance: maintenanceEntries.take(10).toList(),
    ));
  }
}
