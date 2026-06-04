// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehicleMaintenanceEntriesHash() =>
    r'6b86eb23671832ad2cbd7ac2fd28a2b45df30398';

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

/// See also [vehicleMaintenanceEntries].
@ProviderFor(vehicleMaintenanceEntries)
const vehicleMaintenanceEntriesProvider = VehicleMaintenanceEntriesFamily();

/// See also [vehicleMaintenanceEntries].
class VehicleMaintenanceEntriesFamily
    extends Family<AsyncValue<List<Maintenance>>> {
  /// See also [vehicleMaintenanceEntries].
  const VehicleMaintenanceEntriesFamily();

  /// See also [vehicleMaintenanceEntries].
  VehicleMaintenanceEntriesProvider call(String vehicleId) {
    return VehicleMaintenanceEntriesProvider(vehicleId);
  }

  @override
  VehicleMaintenanceEntriesProvider getProviderOverride(
    covariant VehicleMaintenanceEntriesProvider provider,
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
  String? get name => r'vehicleMaintenanceEntriesProvider';
}

/// See also [vehicleMaintenanceEntries].
class VehicleMaintenanceEntriesProvider
    extends AutoDisposeStreamProvider<List<Maintenance>> {
  /// See also [vehicleMaintenanceEntries].
  VehicleMaintenanceEntriesProvider(String vehicleId)
    : this._internal(
        (ref) => vehicleMaintenanceEntries(
          ref as VehicleMaintenanceEntriesRef,
          vehicleId,
        ),
        from: vehicleMaintenanceEntriesProvider,
        name: r'vehicleMaintenanceEntriesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$vehicleMaintenanceEntriesHash,
        dependencies: VehicleMaintenanceEntriesFamily._dependencies,
        allTransitiveDependencies:
            VehicleMaintenanceEntriesFamily._allTransitiveDependencies,
        vehicleId: vehicleId,
      );

  VehicleMaintenanceEntriesProvider._internal(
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
    Stream<List<Maintenance>> Function(VehicleMaintenanceEntriesRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: VehicleMaintenanceEntriesProvider._internal(
        (ref) => create(ref as VehicleMaintenanceEntriesRef),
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
  AutoDisposeStreamProviderElement<List<Maintenance>> createElement() {
    return _VehicleMaintenanceEntriesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleMaintenanceEntriesProvider &&
        other.vehicleId == vehicleId;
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
mixin VehicleMaintenanceEntriesRef
    on AutoDisposeStreamProviderRef<List<Maintenance>> {
  /// The parameter `vehicleId` of this provider.
  String get vehicleId;
}

class _VehicleMaintenanceEntriesProviderElement
    extends AutoDisposeStreamProviderElement<List<Maintenance>>
    with VehicleMaintenanceEntriesRef {
  _VehicleMaintenanceEntriesProviderElement(super.provider);

  @override
  String get vehicleId =>
      (origin as VehicleMaintenanceEntriesProvider).vehicleId;
}

String _$allMaintenanceEntriesHash() =>
    r'51ab4b8799b87521649085fbc9e06182e394a36c';

/// See also [allMaintenanceEntries].
@ProviderFor(allMaintenanceEntries)
final allMaintenanceEntriesProvider =
    AutoDisposeStreamProvider<List<Maintenance>>.internal(
      allMaintenanceEntries,
      name: r'allMaintenanceEntriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allMaintenanceEntriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllMaintenanceEntriesRef =
    AutoDisposeStreamProviderRef<List<Maintenance>>;
String _$maintenanceCategoriesHash() =>
    r'fea533458d7bb9b1a1180dff6d97c3ba51cd093e';

/// See also [maintenanceCategories].
@ProviderFor(maintenanceCategories)
final maintenanceCategoriesProvider =
    AutoDisposeStreamProvider<List<MaintenanceCategory>>.internal(
      maintenanceCategories,
      name: r'maintenanceCategoriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$maintenanceCategoriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MaintenanceCategoriesRef =
    AutoDisposeStreamProviderRef<List<MaintenanceCategory>>;
String _$maintenanceControllerHash() =>
    r'20e379cd7b35f655dbc6dfcc8044bd9f87815644';

/// See also [MaintenanceController].
@ProviderFor(MaintenanceController)
final maintenanceControllerProvider =
    AutoDisposeNotifierProvider<
      MaintenanceController,
      AsyncValue<void>
    >.internal(
      MaintenanceController.new,
      name: r'maintenanceControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$maintenanceControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MaintenanceController = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
