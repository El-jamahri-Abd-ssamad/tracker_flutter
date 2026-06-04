import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance.freezed.dart';
part 'maintenance.g.dart';

@freezed
class Maintenance with _$Maintenance {
  const factory Maintenance({
    required String id,
    required String vehicleId,
    required DateTime date,
    required String description,
    required double amount,
    required String categoryId,
  }) = _Maintenance;

  factory Maintenance.fromJson(Map<String, dynamic> json) => _$MaintenanceFromJson(json);
}

@freezed
class MaintenanceCategory with _$MaintenanceCategory {
  const factory MaintenanceCategory({
    required String id,
    required String name,
  }) = _MaintenanceCategory;

  factory MaintenanceCategory.fromJson(Map<String, dynamic> json) => _$MaintenanceCategoryFromJson(json);
}
