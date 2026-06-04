// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehiclesListHash() => r'1e956ebc2fad9a53dd15348f4571cd837c5f47d2';

/// See also [vehiclesList].
@ProviderFor(vehiclesList)
final vehiclesListProvider = AutoDisposeStreamProvider<List<Vehicle>>.internal(
  vehiclesList,
  name: r'vehiclesListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$vehiclesListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef VehiclesListRef = AutoDisposeStreamProviderRef<List<Vehicle>>;
String _$vehicleControllerHash() => r'882da8da360aebf385c489fc3b1300ab9b14badc';

/// See also [VehicleController].
@ProviderFor(VehicleController)
final vehicleControllerProvider =
    AutoDisposeNotifierProvider<VehicleController, AsyncValue<void>>.internal(
      VehicleController.new,
      name: r'vehicleControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$vehicleControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$VehicleController = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
