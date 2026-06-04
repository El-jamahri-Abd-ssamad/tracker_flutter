import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/models/fuel_entry.dart';
import '../../../infrastructure/repositories/firestore_fuel_repository.dart';

part 'fuel_controller.g.dart';

@riverpod
class FuelController extends _$FuelController {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> addFuelEntry({
    required String vehicleId,
    required DateTime date,
    required double liters,
    required double amount,
    required double odometer,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final entry = FuelEntry(
        id: '', // Firestore will generate this
        vehicleId: vehicleId,
        date: date,
        liters: liters,
        amount: amount,
        odometer: odometer,
      );
      await ref.read(fuelRepositoryProvider).addFuelEntry(entry);
    });
  }

  Future<void> deleteFuelEntry(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(fuelRepositoryProvider).deleteFuelEntry(id);
    });
  }
}

@riverpod
Stream<List<FuelEntry>> vehicleFuelEntries(VehicleFuelEntriesRef ref, String vehicleId) {
  return ref.watch(fuelRepositoryProvider).watchFuelEntries(vehicleId);
}

@riverpod
Stream<List<FuelEntry>> allFuelEntries(AllFuelEntriesRef ref) {
  return ref.watch(fuelRepositoryProvider).watchAllFuelEntries();
}
