import '../models/vehicle.dart';

abstract class IVehicleRepository {
  Stream<List<Vehicle>> watchVehicles();
  Future<void> addVehicle(Vehicle vehicle);
  Future<void> updateVehicle(Vehicle vehicle);
  Future<void> deleteVehicle(String vehicleId);
}
