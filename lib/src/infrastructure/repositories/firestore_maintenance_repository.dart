import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/maintenance.dart';
import '../../domain/repositories/i_maintenance_repository.dart';
import 'auth_repository.dart';

part 'firestore_maintenance_repository.g.dart';

class FirestoreMaintenanceRepository implements IMaintenanceRepository {
  FirestoreMaintenanceRepository(this._firestore, this._uid);
  final FirebaseFirestore _firestore;
  final String _uid;

  CollectionReference<Map<String, dynamic>> get _maintenanceCollection =>
      _firestore.collection('users').doc(_uid).collection('maintenance');

  CollectionReference<Map<String, dynamic>> get _categoriesCollection =>
      _firestore.collection('users').doc(_uid).collection('maintenance_categories');

  @override
  Stream<List<Maintenance>> watchMaintenanceEntries(String vehicleId) {
    return _maintenanceCollection
        .where('vehicleId', isEqualTo: vehicleId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Maintenance.fromJson({...doc.data(), 'id': doc.id})).toList();
    });
  }

  @override
  Stream<List<Maintenance>> watchAllMaintenanceEntries() {
    return _maintenanceCollection.orderBy('date', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Maintenance.fromJson({...doc.data(), 'id': doc.id})).toList();
    });
  }

  @override
  Future<void> addMaintenanceEntry(Maintenance entry) async {
    await _maintenanceCollection.add(entry.toJson()..remove('id'));
  }

  @override
  Future<void> deleteMaintenanceEntry(String entryId) async {
    await _maintenanceCollection.doc(entryId).delete();
  }

  @override
  Stream<List<MaintenanceCategory>> watchCategories() {
    return _categoriesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => MaintenanceCategory.fromJson({...doc.data(), 'id': doc.id})).toList();
    });
  }

  @override
  Future<void> addCategory(MaintenanceCategory category) async {
    await _categoriesCollection.add(category.toJson()..remove('id'));
  }
}

@riverpod
IMaintenanceRepository maintenanceRepository(MaintenanceRepositoryRef ref) {
  final auth = ref.watch(authRepositoryProvider);
  final user = auth.currentUser;
  if (user == null) throw Exception('User not authenticated');
  return FirestoreMaintenanceRepository(FirebaseFirestore.instance, user.uid);
}
