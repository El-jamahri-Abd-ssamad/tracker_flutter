import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/models/vehicle.dart';
import '../../../infrastructure/repositories/firestore_vehicle_repository.dart';

part 'vehicle_controller.g.dart';

@riverpod
class VehicleController extends _$VehicleController {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> addVehicle({
    required String name,
    required String licensePlate,
    required String model,
    required int year,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final vehicle = Vehicle(
        id: '', // Firestore will generate this
        name: name,
        licensePlate: licensePlate,
        model: model,
        year: year,
      );
      await ref.read(vehicleRepositoryProvider).addVehicle(vehicle);
    });
  }

  Future<void> deleteVehicle(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleRepositoryProvider).deleteVehicle(id);
    });
  }
}

@riverpod
Stream<List<Vehicle>> vehiclesList(VehiclesListRef ref) {
  return ref.watch(vehicleRepositoryProvider).watchVehicles();
}
