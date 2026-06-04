// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehicleFuelEntriesHash() =>
    r'ea97ed3421ff221f9ee6efaa9d228add3b2e0118';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [vehicleFuelEntries].
@ProviderFor(vehicleFuelEntries)
const vehicleFuelEntriesProvider = VehicleFuelEntriesFamily();

/// See also [vehicleFuelEntries].
class VehicleFuelEntriesFamily extends Family<AsyncValue<List<FuelEntry>>> {
  /// See also [vehicleFuelEntries].
  const VehicleFuelEntriesFamily();

  /// See also [vehicleFuelEntries].
  VehicleFuelEntriesProvider call(String vehicleId) {
    return VehicleFuelEntriesProvider(vehicleId);
  }

  @override
  VehicleFuelEntriesProvider getProviderOverride(
    covariant VehicleFuelEntriesProvider provider,
  ) {
    return call(provider.vehicleId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'vehicleFuelEntriesProvider';
}

/// See also [vehicleFuelEntries].
class VehicleFuelEntriesProvider
    extends AutoDisposeStreamProvider<List<FuelEntry>> {
  /// See also [vehicleFuelEntries].
  VehicleFuelEntriesProvider(String vehicleId)
    : this._internal(
        (ref) => vehicleFuelEntries(ref as VehicleFuelEntriesRef, vehicleId),
        from: vehicleFuelEntriesProvider,
        name: r'vehicleFuelEntriesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$vehicleFuelEntriesHash,
        dependencies: VehicleFuelEntriesFamily._dependencies,
        allTransitiveDependencies:
            VehicleFuelEntriesFamily._allTransitiveDependencies,
        vehicleId: vehicleId,
      );

  VehicleFuelEntriesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.vehicleId,
  }) : super.internal();

  final String vehicleId;

  @override
  Override overrideWith(
    Stream<List<FuelEntry>> Function(VehicleFuelEntriesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: VehicleFuelEntriesProvider._internal(
        (ref) => create(ref as VehicleFuelEntriesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        vehicleId: vehicleId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<FuelEntry>> createElement() {
    return _VehicleFuelEntriesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleFuelEntriesProvider && other.vehicleId == vehicleId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, vehicleId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin VehicleFuelEntriesRef on AutoDisposeStreamProviderRef<List<FuelEntry>> {
  /// The parameter `vehicleId` of this provider.
  String get vehicleId;
}

class _VehicleFuelEntriesProviderElement
    extends AutoDisposeStreamProviderElement<List<FuelEntry>>
    with VehicleFuelEntriesRef {
  _VehicleFuelEntriesProviderElement(super.provider);

  @override
  String get vehicleId => (origin as VehicleFuelEntriesProvider).vehicleId;
}

String _$allFuelEntriesHash() => r'a9ea31cb7101bb71a8907a0ced089d70c91b8263';

/// See also [allFuelEntries].
@ProviderFor(allFuelEntries)
final allFuelEntriesProvider =
    AutoDisposeStreamProvider<List<FuelEntry>>.internal(
      allFuelEntries,
      name: r'allFuelEntriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allFuelEntriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllFuelEntriesRef = AutoDisposeStreamProviderRef<List<FuelEntry>>;
String _$fuelControllerHash() => r'74aed7ab7d7d23bfa28f97cd202b077c31e71907';

/// See also [FuelController].
@ProviderFor(FuelController)
final fuelControllerProvider =
    AutoDisposeNotifierProvider<FuelController, AsyncValue<void>>.internal(
      FuelController.new,
      name: r'fuelControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fuelControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FuelController = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
