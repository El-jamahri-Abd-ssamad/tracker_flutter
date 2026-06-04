import '../models/fuel_entry.dart';

abstract class IFuelRepository {
  Stream<List<FuelEntry>> watchFuelEntries(String vehicleId);
  Stream<List<FuelEntry>> watchAllFuelEntries();
  Future<void> addFuelEntry(FuelEntry entry);
  Future<void> deleteFuelEntry(String entryId);
}
