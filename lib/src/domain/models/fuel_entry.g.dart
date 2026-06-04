// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FuelEntryImpl _$$FuelEntryImplFromJson(Map<String, dynamic> json) =>
    _$FuelEntryImpl(
      id: json['id'] as String,
      vehicleId: json['vehicleId'] as String,
      date: DateTime.parse(json['date'] as String),
      liters: (json['liters'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
      odometer: (json['odometer'] as num).toDouble(),
    );

Map<String, dynamic> _$$FuelEntryImplToJson(_$FuelEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicleId': instance.vehicleId,
      'date': instance.date.toIso8601String(),
      'liters': instance.liters,
      'amount': instance.amount,
      'odometer': instance.odometer,
    };
