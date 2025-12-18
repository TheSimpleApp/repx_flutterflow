import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CompanyRewardTiersRecord extends FirestoreRecord {
  CompanyRewardTiersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "type" field.
  RewardTierType? _type;
  RewardTierType? get type => _type;
  bool hasType() => _type != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "subtitle" field.
  String? _subtitle;
  String get subtitle => _subtitle ?? '';
  bool hasSubtitle() => _subtitle != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  // "company" field.
  DocumentReference? _company;
  DocumentReference? get company => _company;
  bool hasCompany() => _company != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "isArchived" field.
  bool? _isArchived;
  bool get isArchived => _isArchived ?? false;
  bool hasIsArchived() => _isArchived != null;

  void _initializeFields() {
    _type = snapshotData['type'] is RewardTierType
        ? snapshotData['type']
        : deserializeEnum<RewardTierType>(snapshotData['type']);
    _title = snapshotData['title'] as String?;
    _subtitle = snapshotData['subtitle'] as String?;
    _image = snapshotData['image'] as String?;
    _amount = castToType<int>(snapshotData['amount']);
    _company = snapshotData['company'] as DocumentReference?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
    _isArchived = snapshotData['isArchived'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('company_reward_tiers');

  static Stream<CompanyRewardTiersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CompanyRewardTiersRecord.fromSnapshot(s));

  static Future<CompanyRewardTiersRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => CompanyRewardTiersRecord.fromSnapshot(s));

  static CompanyRewardTiersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CompanyRewardTiersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CompanyRewardTiersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CompanyRewardTiersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CompanyRewardTiersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CompanyRewardTiersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCompanyRewardTiersRecordData({
  RewardTierType? type,
  String? title,
  String? subtitle,
  String? image,
  int? amount,
  DocumentReference? company,
  DateTime? createdAt,
  DateTime? updatedAt,
  bool? isArchived,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'type': type,
      'title': title,
      'subtitle': subtitle,
      'image': image,
      'amount': amount,
      'company': company,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isArchived': isArchived,
    }.withoutNulls,
  );

  return firestoreData;
}

class CompanyRewardTiersRecordDocumentEquality
    implements Equality<CompanyRewardTiersRecord> {
  const CompanyRewardTiersRecordDocumentEquality();

  @override
  bool equals(CompanyRewardTiersRecord? e1, CompanyRewardTiersRecord? e2) {
    return e1?.type == e2?.type &&
        e1?.title == e2?.title &&
        e1?.subtitle == e2?.subtitle &&
        e1?.image == e2?.image &&
        e1?.amount == e2?.amount &&
        e1?.company == e2?.company &&
        e1?.createdAt == e2?.createdAt &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.isArchived == e2?.isArchived;
  }

  @override
  int hash(CompanyRewardTiersRecord? e) => const ListEquality().hash([
        e?.type,
        e?.title,
        e?.subtitle,
        e?.image,
        e?.amount,
        e?.company,
        e?.createdAt,
        e?.updatedAt,
        e?.isArchived
      ]);

  @override
  bool isValidKey(Object? o) => o is CompanyRewardTiersRecord;
}
