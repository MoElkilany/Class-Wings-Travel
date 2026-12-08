import 'package:cloud_firestore/cloud_firestore.dart';

typedef FromJson<T> = T Function(Map<String, dynamic> json);
typedef ToJson<T> = Map<String, dynamic> Function(T value);

/// Typed access to one Firestore collection. Subclasses add the queries each
/// screen needs. The doc id is injected as `id` on read and never written.
class CollectionRepository<T> {
  CollectionRepository({
    required CollectionReference<Map<String, dynamic>> collection,
    required FromJson<T> fromJson,
    required ToJson<T> toJson,
    this.idField = 'id',
  })  : _raw = collection,
        _fromJson = fromJson,
        _toJson = toJson;

  final CollectionReference<Map<String, dynamic>> _raw;
  final FromJson<T> _fromJson;
  final ToJson<T> _toJson;
  final String idField;

  CollectionReference<T> get ref => _raw.withConverter<T>(
        fromFirestore: (snap, _) => _fromJson({...?snap.data(), idField: snap.id}),
        toFirestore: (value, _) => _toJson(value),
      );

  String newId() => _raw.doc().id;

  Stream<T?> watch(String id) => ref.doc(id).snapshots().map((s) => s.data());

  Future<T?> get(String id) async => (await ref.doc(id).get()).data();

  Stream<List<T>> watchQuery(Query<T> query) =>
      query.snapshots().map((s) => s.docs.map((d) => d.data()).toList());

  Stream<List<T>> watchAll() => watchQuery(ref);

  /// Writes the whole of [value] with the audit stamp for [uid]
  /// (`updatedBy`/`updatedAt`, plus `createdBy`/`createdAt` when [isNew]).
  /// Edits replace the doc, so removed fields really go away. Models with
  /// server-owned fields (Booking.paid/remaining) must use [update] instead.
  /// Returns the doc id.
  Future<String> save(
    T value, {
    String? id,
    required String uid,
    bool isNew = false,
  }) async {
    final docId = id ?? newId();
    final data = {
      ..._toJson(value),
      ...auditStamp(uid, isNew: isNew),
    };
    await _raw.doc(docId).set(data);
    return docId;
  }

  /// Partial update with the audit stamp.
  Future<void> update(String id, Map<String, Object?> fields, {required String uid}) =>
      _raw.doc(id).update({...fields, ...auditStamp(uid)});

  Future<void> delete(String id) => _raw.doc(id).delete();
}

/// `updatedBy`/`updatedAt` (and created* on create) for every staff write.
Map<String, Object> auditStamp(String uid, {bool isNew = false}) => {
      if (isNew) 'createdBy': uid,
      if (isNew) 'createdAt': FieldValue.serverTimestamp(),
      'updatedBy': uid,
      'updatedAt': FieldValue.serverTimestamp(),
    };
