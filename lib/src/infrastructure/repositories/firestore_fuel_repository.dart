import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/fuel_entry.dart';
import '../../domain/repositories/i_fuel_repository.dart';
import 'auth_repository.dart';

part 'firestore_fuel_repository.g.dart';

class FirestoreFuelRepository implements IFuelRepository {
  FirestoreFuelRepository(this._firestore, this._uid);
  final FirebaseFirestore _firestore;
  final String _uid;

  CollectionReference<Map<String, dynamic>> get _fuelCollection =>
      _firestore.collection('users').doc(_uid).collection('fuel_entries');

  @override
  Stream<List<FuelEntry>> watchFuelEntries(String vehicleId) {
    return _fuelCollection
        .where('vehicleId', isEqualTo: vehicleId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => FuelEntry.fromJson({...doc.data(), 'id': doc.id})).toList();
    });
  }

  @override
  Stream<List<FuelEntry>> watchAllFuelEntries() {
    return _fuelCollection.orderBy('date', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => FuelEntry.fromJson({...doc.data(), 'id': doc.id})).toList();
    });
  }

  @override
  Future<void> addFuelEntry(FuelEntry entry) async {
    await _fuelCollection.add(entry.toJson()..remove('id'));
  }

  @override
  Future<void> deleteFuelEntry(String entryId) async {
    await _fuelCollection.doc(entryId).delete();
  }
}

@riverpod
IFuelRepository fuelRepository(FuelRepositoryRef ref) {
  final auth = ref.watch(authRepositoryProvider);
  final user = auth.currentUser;
  if (user == null) throw Exception('User not authenticated');
  return FirestoreFuelRepository(FirebaseFirestore.instance, user.uid);
}
