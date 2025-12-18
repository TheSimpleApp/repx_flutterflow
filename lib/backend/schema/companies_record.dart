import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CompaniesRecord extends FirestoreRecord {
  CompaniesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "logo" field.
  String? _logo;
  String get logo => _logo ?? '';
  bool hasLogo() => _logo != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "invite_code" field.
  int? _inviteCode;
  int get inviteCode => _inviteCode ?? 0;
  bool hasInviteCode() => _inviteCode != null;

  // "ghl_id" field.
  String? _ghlId;
  String get ghlId => _ghlId ?? '';
  bool hasGhlId() => _ghlId != null;

  // "users" field.
  List<DocumentReference>? _users;
  List<DocumentReference> get users => _users ?? const [];
  bool hasUsers() => _users != null;

  // "website" field.
  String? _website;
  String get website => _website ?? '';
  bool hasWebsite() => _website != null;

  // "subscription_tier" field.
  String? _subscriptionTier;
  String get subscriptionTier => _subscriptionTier ?? '';
  bool hasSubscriptionTier() => _subscriptionTier != null;

  // "owners" field.
  List<DocumentReference>? _owners;
  List<DocumentReference> get owners => _owners ?? const [];
  bool hasOwners() => _owners != null;

  // "ghl_webhook_id" field.
  String? _ghlWebhookId;
  String get ghlWebhookId => _ghlWebhookId ?? '';
  bool hasGhlWebhookId() => _ghlWebhookId != null;

  // "industry" field.
  String? _industry;
  String get industry => _industry ?? '';
  bool hasIndustry() => _industry != null;

  // "calendar_link" field.
  String? _calendarLink;
  String get calendarLink => _calendarLink ?? '';
  bool hasCalendarLink() => _calendarLink != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _logo = snapshotData['logo'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
    _inviteCode = castToType<int>(snapshotData['invite_code']);
    _ghlId = snapshotData['ghl_id'] as String?;
    _users = getDataList(snapshotData['users']);
    _website = snapshotData['website'] as String?;
    _subscriptionTier = snapshotData['subscription_tier'] as String?;
    _owners = getDataList(snapshotData['owners']);
    _ghlWebhookId = snapshotData['ghl_webhook_id'] as String?;
    _industry = snapshotData['industry'] as String?;
    _calendarLink = snapshotData['calendar_link'] as String?;
    _phone = snapshotData['phone'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('companies');

  static Stream<CompaniesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CompaniesRecord.fromSnapshot(s));

  static Future<CompaniesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CompaniesRecord.fromSnapshot(s));

  static CompaniesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CompaniesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CompaniesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CompaniesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CompaniesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CompaniesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCompaniesRecordData({
  String? name,
  String? logo,
  DateTime? createdAt,
  DateTime? updatedAt,
  int? inviteCode,
  String? ghlId,
  String? website,
  String? subscriptionTier,
  String? ghlWebhookId,
  String? industry,
  String? calendarLink,
  String? phone,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'logo': logo,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'invite_code': inviteCode,
      'ghl_id': ghlId,
      'website': website,
      'subscription_tier': subscriptionTier,
      'ghl_webhook_id': ghlWebhookId,
      'industry': industry,
      'calendar_link': calendarLink,
      'phone': phone,
    }.withoutNulls,
  );

  return firestoreData;
}

class CompaniesRecordDocumentEquality implements Equality<CompaniesRecord> {
  const CompaniesRecordDocumentEquality();

  @override
  bool equals(CompaniesRecord? e1, CompaniesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.logo == e2?.logo &&
        e1?.createdAt == e2?.createdAt &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.inviteCode == e2?.inviteCode &&
        e1?.ghlId == e2?.ghlId &&
        listEquality.equals(e1?.users, e2?.users) &&
        e1?.website == e2?.website &&
        e1?.subscriptionTier == e2?.subscriptionTier &&
        listEquality.equals(e1?.owners, e2?.owners) &&
        e1?.ghlWebhookId == e2?.ghlWebhookId &&
        e1?.industry == e2?.industry &&
        e1?.calendarLink == e2?.calendarLink &&
        e1?.phone == e2?.phone;
  }

  @override
  int hash(CompaniesRecord? e) => const ListEquality().hash([
        e?.name,
        e?.logo,
        e?.createdAt,
        e?.updatedAt,
        e?.inviteCode,
        e?.ghlId,
        e?.users,
        e?.website,
        e?.subscriptionTier,
        e?.owners,
        e?.ghlWebhookId,
        e?.industry,
        e?.calendarLink,
        e?.phone
      ]);

  @override
  bool isValidKey(Object? o) => o is CompaniesRecord;
}
