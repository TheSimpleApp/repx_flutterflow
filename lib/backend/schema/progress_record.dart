import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProgressRecord extends FirestoreRecord {
  ProgressRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "contactsImported" field.
  int? _contactsImported;
  int get contactsImported => _contactsImported ?? 0;
  bool hasContactsImported() => _contactsImported != null;

  // "contactsUpdated" field.
  int? _contactsUpdated;
  int get contactsUpdated => _contactsUpdated ?? 0;
  bool hasContactsUpdated() => _contactsUpdated != null;

  // "contactsDeleted" field.
  int? _contactsDeleted;
  int get contactsDeleted => _contactsDeleted ?? 0;
  bool hasContactsDeleted() => _contactsDeleted != null;

  // "contactsTotal" field.
  int? _contactsTotal;
  int get contactsTotal => _contactsTotal ?? 0;
  bool hasContactsTotal() => _contactsTotal != null;

  // "contactsProcessed" field.
  int? _contactsProcessed;
  int get contactsProcessed => _contactsProcessed ?? 0;
  bool hasContactsProcessed() => _contactsProcessed != null;

  // "lastContactSync" field.
  DateTime? _lastContactSync;
  DateTime? get lastContactSync => _lastContactSync;
  bool hasLastContactSync() => _lastContactSync != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _contactsImported = castToType<int>(snapshotData['contactsImported']);
    _contactsUpdated = castToType<int>(snapshotData['contactsUpdated']);
    _contactsDeleted = castToType<int>(snapshotData['contactsDeleted']);
    _contactsTotal = castToType<int>(snapshotData['contactsTotal']);
    _contactsProcessed = castToType<int>(snapshotData['contactsProcessed']);
    _lastContactSync = snapshotData['lastContactSync'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('progress')
          : FirebaseFirestore.instance.collectionGroup('progress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('progress').doc(id);

  static Stream<ProgressRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProgressRecord.fromSnapshot(s));

  static Future<ProgressRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProgressRecord.fromSnapshot(s));

  static ProgressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProgressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProgressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProgressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProgressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProgressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProgressRecordData({
  int? contactsImported,
  int? contactsUpdated,
  int? contactsDeleted,
  int? contactsTotal,
  int? contactsProcessed,
  DateTime? lastContactSync,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'contactsImported': contactsImported,
      'contactsUpdated': contactsUpdated,
      'contactsDeleted': contactsDeleted,
      'contactsTotal': contactsTotal,
      'contactsProcessed': contactsProcessed,
      'lastContactSync': lastContactSync,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProgressRecordDocumentEquality implements Equality<ProgressRecord> {
  const ProgressRecordDocumentEquality();

  @override
  bool equals(ProgressRecord? e1, ProgressRecord? e2) {
    return e1?.contactsImported == e2?.contactsImported &&
        e1?.contactsUpdated == e2?.contactsUpdated &&
        e1?.contactsDeleted == e2?.contactsDeleted &&
        e1?.contactsTotal == e2?.contactsTotal &&
        e1?.contactsProcessed == e2?.contactsProcessed &&
        e1?.lastContactSync == e2?.lastContactSync;
  }

  @override
  int hash(ProgressRecord? e) => const ListEquality().hash([
        e?.contactsImported,
        e?.contactsUpdated,
        e?.contactsDeleted,
        e?.contactsTotal,
        e?.contactsProcessed,
        e?.lastContactSync
      ]);

  @override
  bool isValidKey(Object? o) => o is ProgressRecord;
}
