import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRewardsRecord extends FirestoreRecord {
  UserRewardsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "company" field.
  DocumentReference? _company;
  DocumentReference? get company => _company;
  bool hasCompany() => _company != null;

  // "reward" field.
  DocumentReference? _reward;
  DocumentReference? get reward => _reward;
  bool hasReward() => _reward != null;

  // "reward_title" field.
  String? _rewardTitle;
  String get rewardTitle => _rewardTitle ?? '';
  bool hasRewardTitle() => _rewardTitle != null;

  // "reward_subtitle" field.
  String? _rewardSubtitle;
  String get rewardSubtitle => _rewardSubtitle ?? '';
  bool hasRewardSubtitle() => _rewardSubtitle != null;

  // "reward_type" field.
  RewardTierType? _rewardType;
  RewardTierType? get rewardType => _rewardType;
  bool hasRewardType() => _rewardType != null;

  // "reward_amount_required" field.
  int? _rewardAmountRequired;
  int get rewardAmountRequired => _rewardAmountRequired ?? 0;
  bool hasRewardAmountRequired() => _rewardAmountRequired != null;

  // "achievedAt" field.
  DateTime? _achievedAt;
  DateTime? get achievedAt => _achievedAt;
  bool hasAchievedAt() => _achievedAt != null;

  // "fulfilledAt" field.
  DateTime? _fulfilledAt;
  DateTime? get fulfilledAt => _fulfilledAt;
  bool hasFulfilledAt() => _fulfilledAt != null;

  // "successConfirmation" field.
  bool? _successConfirmation;
  bool get successConfirmation => _successConfirmation ?? false;
  bool hasSuccessConfirmation() => _successConfirmation != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _company = snapshotData['company'] as DocumentReference?;
    _reward = snapshotData['reward'] as DocumentReference?;
    _rewardTitle = snapshotData['reward_title'] as String?;
    _rewardSubtitle = snapshotData['reward_subtitle'] as String?;
    _rewardType = snapshotData['reward_type'] is RewardTierType
        ? snapshotData['reward_type']
        : deserializeEnum<RewardTierType>(snapshotData['reward_type']);
    _rewardAmountRequired =
        castToType<int>(snapshotData['reward_amount_required']);
    _achievedAt = snapshotData['achievedAt'] as DateTime?;
    _fulfilledAt = snapshotData['fulfilledAt'] as DateTime?;
    _successConfirmation = snapshotData['successConfirmation'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user_rewards');

  static Stream<UserRewardsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRewardsRecord.fromSnapshot(s));

  static Future<UserRewardsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRewardsRecord.fromSnapshot(s));

  static UserRewardsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserRewardsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRewardsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRewardsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRewardsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRewardsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRewardsRecordData({
  DocumentReference? user,
  DocumentReference? company,
  DocumentReference? reward,
  String? rewardTitle,
  String? rewardSubtitle,
  RewardTierType? rewardType,
  int? rewardAmountRequired,
  DateTime? achievedAt,
  DateTime? fulfilledAt,
  bool? successConfirmation,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'company': company,
      'reward': reward,
      'reward_title': rewardTitle,
      'reward_subtitle': rewardSubtitle,
      'reward_type': rewardType,
      'reward_amount_required': rewardAmountRequired,
      'achievedAt': achievedAt,
      'fulfilledAt': fulfilledAt,
      'successConfirmation': successConfirmation,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRewardsRecordDocumentEquality implements Equality<UserRewardsRecord> {
  const UserRewardsRecordDocumentEquality();

  @override
  bool equals(UserRewardsRecord? e1, UserRewardsRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.company == e2?.company &&
        e1?.reward == e2?.reward &&
        e1?.rewardTitle == e2?.rewardTitle &&
        e1?.rewardSubtitle == e2?.rewardSubtitle &&
        e1?.rewardType == e2?.rewardType &&
        e1?.rewardAmountRequired == e2?.rewardAmountRequired &&
        e1?.achievedAt == e2?.achievedAt &&
        e1?.fulfilledAt == e2?.fulfilledAt &&
        e1?.successConfirmation == e2?.successConfirmation;
  }

  @override
  int hash(UserRewardsRecord? e) => const ListEquality().hash([
        e?.user,
        e?.company,
        e?.reward,
        e?.rewardTitle,
        e?.rewardSubtitle,
        e?.rewardType,
        e?.rewardAmountRequired,
        e?.achievedAt,
        e?.fulfilledAt,
        e?.successConfirmation
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRewardsRecord;
}
