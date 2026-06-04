import '../models/maintenance.dart';

abstract class IMaintenanceRepository {
  Stream<List<Maintenance>> watchMaintenanceEntries(String vehicleId);
  Stream<List<Maintenance>> watchAllMaintenanceEntries();
  Future<void> addMaintenanceEntry(Maintenance entry);
  Future<void> deleteMaintenanceEntry(String entryId);
  
  Stream<List<MaintenanceCategory>> watchCategories();
  Future<void> addCategory(MaintenanceCategory category);
}
