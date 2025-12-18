import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContactsRecord extends FirestoreRecord {
  ContactsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhoneField() => _phone != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmailField() => _email != null;

  // "hasPhone" field.
  bool? _hasPhone;
  bool get hasPhone => _hasPhone ?? false;
  bool hasHasPhone() => _hasPhone != null;

  // "hasEmail" field.
  bool? _hasEmail;
  bool get hasEmail => _hasEmail ?? false;
  bool hasHasEmail() => _hasEmail != null;

  // "isProcessed" field.
  bool? _isProcessed;
  bool get isProcessed => _isProcessed ?? false;
  bool hasIsProcessed() => _isProcessed != null;

  // "processedAt" field.
  DateTime? _processedAt;
  DateTime? get processedAt => _processedAt;
  bool hasProcessedAt() => _processedAt != null;

  // "swipeDirection" field.
  String? _swipeDirection;
  String get swipeDirection => _swipeDirection ?? '';
  bool hasSwipeDirection() => _swipeDirection != null;

  // "swipeResult" field.
  String? _swipeResult;
  String get swipeResult => _swipeResult ?? '';
  bool hasSwipeResult() => _swipeResult != null;

  // "prospectType" field.
  String? _prospectType;
  String get prospectType => _prospectType ?? '';
  bool hasProspectType() => _prospectType != null;

  // "swipedAt" field.
  DateTime? _swipedAt;
  DateTime? get swipedAt => _swipedAt;
  bool hasSwipedAt() => _swipedAt != null;

  // "phoneHash" field.
  String? _phoneHash;
  String get phoneHash => _phoneHash ?? '';
  bool hasPhoneHash() => _phoneHash != null;

  // "importedAt" field.
  DateTime? _importedAt;
  DateTime? get importedAt => _importedAt;
  bool hasImportedAt() => _importedAt != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotesField() => _notes != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddressField() => _address != null;

  // "addressStreet" field.
  String? _addressStreet;
  String get addressStreet => _addressStreet ?? '';
  bool hasAddressStreet() => _addressStreet != null;

  // "addressCity" field.
  String? _addressCity;
  String get addressCity => _addressCity ?? '';
  bool hasAddressCity() => _addressCity != null;

  // "addressState" field.
  String? _addressState;
  String get addressState => _addressState ?? '';
  bool hasAddressState() => _addressState != null;

  // "addressZip" field.
  String? _addressZip;
  String get addressZip => _addressZip ?? '';
  bool hasAddressZip() => _addressZip != null;

  // "addressCountry" field.
  String? _addressCountry;
  String get addressCountry => _addressCountry ?? '';
  bool hasAddressCountry() => _addressCountry != null;

  // "hasAddress" field.
  bool? _hasAddress;
  bool get hasAddress => _hasAddress ?? false;
  bool hasHasAddress() => _hasAddress != null;

  // "hasNotes" field.
  bool? _hasNotes;
  bool get hasNotes => _hasNotes ?? false;
  bool hasHasNotes() => _hasNotes != null;

  // "company" field.
  String? _company;
  String get company => _company ?? '';
  bool hasCompanyField() => _company != null;

  // "jobTitle" field.
  String? _jobTitle;
  String get jobTitle => _jobTitle ?? '';
  bool hasJobTitle() => _jobTitle != null;

  // "hasCompany" field.
  bool? _hasCompany;
  bool get hasCompany => _hasCompany ?? false;
  bool hasHasCompany() => _hasCompany != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "deletedAt" field.
  DateTime? _deletedAt;
  DateTime? get deletedAt => _deletedAt;
  bool hasDeletedAt() => _deletedAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as DocumentReference?;
    _name = snapshotData['name'] as String?;
    _phone = snapshotData['phone'] as String?;
    _email = snapshotData['email'] as String?;
    _hasPhone = snapshotData['hasPhone'] as bool?;
    _hasEmail = snapshotData['hasEmail'] as bool?;
    _isProcessed = snapshotData['isProcessed'] as bool?;
    _processedAt = snapshotData['processedAt'] as DateTime?;
    _swipeDirection = snapshotData['swipeDirection'] as String?;
    _swipeResult = snapshotData['swipeResult'] as String?;
    _prospectType = snapshotData['prospectType'] as String?;
    _swipedAt = snapshotData['swipedAt'] as DateTime?;
    _phoneHash = snapshotData['phoneHash'] as String?;
    _importedAt = snapshotData['importedAt'] as DateTime?;
    _notes = snapshotData['notes'] as String?;
    _address = snapshotData['address'] as String?;
    _addressStreet = snapshotData['addressStreet'] as String?;
    _addressCity = snapshotData['addressCity'] as String?;
    _addressState = snapshotData['addressState'] as String?;
    _addressZip = snapshotData['addressZip'] as String?;
    _addressCountry = snapshotData['addressCountry'] as String?;
    _hasAddress = snapshotData['hasAddress'] as bool?;
    _hasNotes = snapshotData['hasNotes'] as bool?;
    _company = snapshotData['company'] as String?;
    _jobTitle = snapshotData['jobTitle'] as String?;
    _hasCompany = snapshotData['hasCompany'] as bool?;
    _status = snapshotData['status'] as String?;
    _deletedAt = snapshotData['deletedAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('contacts');

  static Stream<ContactsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ContactsRecord.fromSnapshot(s));

  static Future<ContactsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ContactsRecord.fromSnapshot(s));

  static ContactsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ContactsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ContactsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ContactsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ContactsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ContactsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createContactsRecordData({
  DocumentReference? userId,
  String? name,
  String? phone,
  String? email,
  bool? hasPhone,
  bool? hasEmail,
  bool? isProcessed,
  DateTime? processedAt,
  String? swipeDirection,
  String? swipeResult,
  String? prospectType,
  DateTime? swipedAt,
  String? phoneHash,
  DateTime? importedAt,
  String? notes,
  String? address,
  String? addressStreet,
  String? addressCity,
  String? addressState,
  String? addressZip,
  String? addressCountry,
  bool? hasAddress,
  bool? hasNotes,
  String? company,
  String? jobTitle,
  bool? hasCompany,
  String? status,
  DateTime? deletedAt,
  DateTime? updatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'name': name,
      'phone': phone,
      'email': email,
      'hasPhone': hasPhone,
      'hasEmail': hasEmail,
      'isProcessed': isProcessed,
      'processedAt': processedAt,
      'swipeDirection': swipeDirection,
      'swipeResult': swipeResult,
      'prospectType': prospectType,
      'swipedAt': swipedAt,
      'phoneHash': phoneHash,
      'importedAt': importedAt,
      'notes': notes,
      'address': address,
      'addressStreet': addressStreet,
      'addressCity': addressCity,
      'addressState': addressState,
      'addressZip': addressZip,
      'addressCountry': addressCountry,
      'hasAddress': hasAddress,
      'hasNotes': hasNotes,
      'company': company,
      'jobTitle': jobTitle,
      'hasCompany': hasCompany,
      'status': status,
      'deletedAt': deletedAt,
      'updatedAt': updatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ContactsRecordDocumentEquality implements Equality<ContactsRecord> {
  const ContactsRecordDocumentEquality();

  @override
  bool equals(ContactsRecord? e1, ContactsRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.name == e2?.name &&
        e1?.phone == e2?.phone &&
        e1?.email == e2?.email &&
        e1?.hasPhone == e2?.hasPhone &&
        e1?.hasEmail == e2?.hasEmail &&
        e1?.isProcessed == e2?.isProcessed &&
        e1?.processedAt == e2?.processedAt &&
        e1?.swipeDirection == e2?.swipeDirection &&
        e1?.swipeResult == e2?.swipeResult &&
        e1?.prospectType == e2?.prospectType &&
        e1?.swipedAt == e2?.swipedAt &&
        e1?.phoneHash == e2?.phoneHash &&
        e1?.importedAt == e2?.importedAt &&
        e1?.notes == e2?.notes &&
        e1?.address == e2?.address &&
        e1?.addressStreet == e2?.addressStreet &&
        e1?.addressCity == e2?.addressCity &&
        e1?.addressState == e2?.addressState &&
        e1?.addressZip == e2?.addressZip &&
        e1?.addressCountry == e2?.addressCountry &&
        e1?.hasAddress == e2?.hasAddress &&
        e1?.hasNotes == e2?.hasNotes &&
        e1?.company == e2?.company &&
        e1?.jobTitle == e2?.jobTitle &&
        e1?.hasCompany == e2?.hasCompany &&
        e1?.status == e2?.status &&
        e1?.deletedAt == e2?.deletedAt &&
        e1?.updatedAt == e2?.updatedAt;
  }

  @override
  int hash(ContactsRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.name,
        e?.phone,
        e?.email,
        e?.hasPhone,
        e?.hasEmail,
        e?.isProcessed,
        e?.processedAt,
        e?.swipeDirection,
        e?.swipeResult,
        e?.prospectType,
        e?.swipedAt,
        e?.phoneHash,
        e?.importedAt,
        e?.notes,
        e?.address,
        e?.addressStreet,
        e?.addressCity,
        e?.addressState,
        e?.addressZip,
        e?.addressCountry,
        e?.hasAddress,
        e?.hasNotes,
        e?.company,
        e?.jobTitle,
        e?.hasCompany,
        e?.status,
        e?.deletedAt,
        e?.updatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is ContactsRecord;
}
