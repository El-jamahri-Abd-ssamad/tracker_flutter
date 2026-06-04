// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MaintenanceImpl _$$MaintenanceImplFromJson(Map<String, dynamic> json) =>
    _$MaintenanceImpl(
      id: json['id'] as String,
      vehicleId: json['vehicleId'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['categoryId'] as String,
    );

Map<String, dynamic> _$$MaintenanceImplToJson(_$MaintenanceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicleId': instance.vehicleId,
      'date': instance.date.toIso8601String(),
      'description': instance.description,
      'amount': instance.amount,
      'categoryId': instance.categoryId,
    };

_$MaintenanceCategoryImpl _$$MaintenanceCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceCategoryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$$MaintenanceCategoryImplToJson(
  _$MaintenanceCategoryImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
