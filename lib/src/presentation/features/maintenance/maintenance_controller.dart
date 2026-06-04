import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/models/maintenance.dart';
import '../../../infrastructure/repositories/firestore_maintenance_repository.dart';

part 'maintenance_controller.g.dart';

@riverpod
class MaintenanceController extends _$MaintenanceController {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> addMaintenanceEntry({
    required String vehicleId,
    required DateTime date,
    required String description,
    required double amount,
    required String categoryId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final entry = Maintenance(
        id: '', // Firestore will generate this
        vehicleId: vehicleId,
        date: date,
        description: description,
        amount: amount,
        categoryId: categoryId,
      );
      await ref.read(maintenanceRepositoryProvider).addMaintenanceEntry(entry);
    });
  }

  Future<void> addCategory(String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final category = MaintenanceCategory(id: '', name: name);
      await ref.read(maintenanceRepositoryProvider).addCategory(category);
    });
  }

  Future<void> deleteMaintenanceEntry(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(maintenanceRepositoryProvider).deleteMaintenanceEntry(id);
    });
  }
}

@riverpod
Stream<List<Maintenance>> vehicleMaintenanceEntries(VehicleMaintenanceEntriesRef ref, String vehicleId) {
  return ref.watch(maintenanceRepositoryProvider).watchMaintenanceEntries(vehicleId);
}

@riverpod
Stream<List<Maintenance>> allMaintenanceEntries(AllMaintenanceEntriesRef ref) {
  return ref.watch(maintenanceRepositoryProvider).watchAllMaintenanceEntries();
}

@riverpod
Stream<List<MaintenanceCategory>> maintenanceCategories(MaintenanceCategoriesRef ref) {
  return ref.watch(maintenanceRepositoryProvider).watchCategories();
}
