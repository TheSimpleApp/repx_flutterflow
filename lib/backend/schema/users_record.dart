import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "shortDescription" field.
  String? _shortDescription;
  String get shortDescription => _shortDescription ?? '';
  bool hasShortDescription() => _shortDescription != null;

  // "last_active_time" field.
  DateTime? _lastActiveTime;
  DateTime? get lastActiveTime => _lastActiveTime;
  bool hasLastActiveTime() => _lastActiveTime != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "company" field.
  DocumentReference? _company;
  DocumentReference? get company => _company;
  bool hasCompany() => _company != null;

  // "is_onboarded" field.
  bool? _isOnboarded;
  bool get isOnboarded => _isOnboarded ?? false;
  bool hasIsOnboarded() => _isOnboarded != null;

  // "phone_verified" field.
  bool? _phoneVerified;
  bool get phoneVerified => _phoneVerified ?? false;
  bool hasPhoneVerified() => _phoneVerified != null;

  // "shirt_size" field.
  String? _shirtSize;
  String get shirtSize => _shirtSize ?? '';
  bool hasShirtSize() => _shirtSize != null;

  // "autoMode" field.
  bool? _autoMode;
  bool get autoMode => _autoMode ?? false;
  bool hasAutoMode() => _autoMode != null;

  // "recruits_submitted" field.
  int? _recruitsSubmitted;
  int get recruitsSubmitted => _recruitsSubmitted ?? 0;
  bool hasRecruitsSubmitted() => _recruitsSubmitted != null;

  // "recruits_hired" field.
  int? _recruitsHired;
  int get recruitsHired => _recruitsHired ?? 0;
  bool hasRecruitsHired() => _recruitsHired != null;

  // "customers_submitted" field.
  int? _customersSubmitted;
  int get customersSubmitted => _customersSubmitted ?? 0;
  bool hasCustomersSubmitted() => _customersSubmitted != null;

  // "customers_won" field.
  int? _customersWon;
  int get customersWon => _customersWon ?? 0;
  bool hasCustomersWon() => _customersWon != null;

  // "contacts_reviewed" field.
  int? _contactsReviewed;
  int get contactsReviewed => _contactsReviewed ?? 0;
  bool hasContactsReviewed() => _contactsReviewed != null;

  // "contactsUpdated" field.
  int? _contactsUpdated;
  int get contactsUpdated => _contactsUpdated ?? 0;
  bool hasContactsUpdated() => _contactsUpdated != null;

  // "contactsDeleted" field.
  int? _contactsDeleted;
  int get contactsDeleted => _contactsDeleted ?? 0;
  bool hasContactsDeleted() => _contactsDeleted != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _shortDescription = snapshotData['shortDescription'] as String?;
    _lastActiveTime = snapshotData['last_active_time'] as DateTime?;
    _role = snapshotData['role'] as String?;
    _title = snapshotData['title'] as String?;
    _company = snapshotData['company'] as DocumentReference?;
    _isOnboarded = snapshotData['is_onboarded'] as bool?;
    _phoneVerified = snapshotData['phone_verified'] as bool?;
    _shirtSize = snapshotData['shirt_size'] as String?;
    _autoMode = snapshotData['autoMode'] as bool?;
    _recruitsSubmitted = castToType<int>(snapshotData['recruits_submitted']);
    _recruitsHired = castToType<int>(snapshotData['recruits_hired']);
    _customersSubmitted = castToType<int>(snapshotData['customers_submitted']);
    _customersWon = castToType<int>(snapshotData['customers_won']);
    _contactsReviewed = castToType<int>(snapshotData['contacts_reviewed']);
    _contactsUpdated = castToType<int>(snapshotData['contactsUpdated']);
    _contactsDeleted = castToType<int>(snapshotData['contactsDeleted']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? shortDescription,
  DateTime? lastActiveTime,
  String? role,
  String? title,
  DocumentReference? company,
  bool? isOnboarded,
  bool? phoneVerified,
  String? shirtSize,
  bool? autoMode,
  int? recruitsSubmitted,
  int? recruitsHired,
  int? customersSubmitted,
  int? customersWon,
  int? contactsReviewed,
  int? contactsUpdated,
  int? contactsDeleted,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'shortDescription': shortDescription,
      'last_active_time': lastActiveTime,
      'role': role,
      'title': title,
      'company': company,
      'is_onboarded': isOnboarded,
      'phone_verified': phoneVerified,
      'shirt_size': shirtSize,
      'autoMode': autoMode,
      'recruits_submitted': recruitsSubmitted,
      'recruits_hired': recruitsHired,
      'customers_submitted': customersSubmitted,
      'customers_won': customersWon,
      'contacts_reviewed': contactsReviewed,
      'contactsUpdated': contactsUpdated,
      'contactsDeleted': contactsDeleted,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.shortDescription == e2?.shortDescription &&
        e1?.lastActiveTime == e2?.lastActiveTime &&
        e1?.role == e2?.role &&
        e1?.title == e2?.title &&
        e1?.company == e2?.company &&
        e1?.isOnboarded == e2?.isOnboarded &&
        e1?.phoneVerified == e2?.phoneVerified &&
        e1?.shirtSize == e2?.shirtSize &&
        e1?.autoMode == e2?.autoMode &&
        e1?.recruitsSubmitted == e2?.recruitsSubmitted &&
        e1?.recruitsHired == e2?.recruitsHired &&
        e1?.customersSubmitted == e2?.customersSubmitted &&
        e1?.customersWon == e2?.customersWon &&
        e1?.contactsReviewed == e2?.contactsReviewed &&
        e1?.contactsUpdated == e2?.contactsUpdated &&
        e1?.contactsDeleted == e2?.contactsDeleted;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.shortDescription,
        e?.lastActiveTime,
        e?.role,
        e?.title,
        e?.company,
        e?.isOnboarded,
        e?.phoneVerified,
        e?.shirtSize,
        e?.autoMode,
        e?.recruitsSubmitted,
        e?.recruitsHired,
        e?.customersSubmitted,
        e?.customersWon,
        e?.contactsReviewed,
        e?.contactsUpdated,
        e?.contactsDeleted
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
