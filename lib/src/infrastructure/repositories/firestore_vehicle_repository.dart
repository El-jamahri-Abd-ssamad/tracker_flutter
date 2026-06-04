import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/vehicle.dart';
import '../../domain/repositories/i_vehicle_repository.dart';
import 'auth_repository.dart';

part 'firestore_vehicle_repository.g.dart';

class FirestoreVehicleRepository implements IVehicleRepository {
  FirestoreVehicleRepository(this._firestore, this._uid);
  final FirebaseFirestore _firestore;
  final String _uid;

  CollectionReference<Map<String, dynamic>> get _vehiclesCollection =>
      _firestore.collection('users').doc(_uid).collection('vehicles');

  @override
  Stream<List<Vehicle>> watchVehicles() {
    return _vehiclesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Vehicle.fromJson({...doc.data(), 'id': doc.id})).toList();
    }).handleError((error) {
      print('FIRESTORE ERROR (Vehicles): $error');
      throw error;
    });
  }

  @override
  Future<void> addVehicle(Vehicle vehicle) async {
    await _vehiclesCollection.add(vehicle.toJson()..remove('id'));
  }

  @override
  Future<void> updateVehicle(Vehicle vehicle) async {
    await _vehiclesCollection.doc(vehicle.id).update(vehicle.toJson()..remove('id'));
  }

  @override
  Future<void> deleteVehicle(String vehicleId) async {
    await _vehiclesCollection.doc(vehicleId).delete();
  }
}

@riverpod
IVehicleRepository vehicleRepository(VehicleRepositoryRef ref) {
  final auth = ref.watch(authRepositoryProvider);
  final user = auth.currentUser;
  if (user == null) throw Exception('User not authenticated');
  return FirestoreVehicleRepository(FirebaseFirestore.instance, user.uid);
}
