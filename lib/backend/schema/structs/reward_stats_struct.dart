// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RewardStatsStruct extends FFFirebaseStruct {
  RewardStatsStruct({
    int? maxSubmissions,
    int? maxHires,
    int? submissionNextTier,
    int? hireNextTier,
    int? nextSubmissionTierTotal,
    int? nextHireTierTotal,

    /// Returns the current progress in a double format
    double? currentRecruitProgress,

    /// Returns the current progress in a double format
    double? currentHireProgress,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _maxSubmissions = maxSubmissions,
        _maxHires = maxHires,
        _submissionNextTier = submissionNextTier,
        _hireNextTier = hireNextTier,
        _nextSubmissionTierTotal = nextSubmissionTierTotal,
        _nextHireTierTotal = nextHireTierTotal,
        _currentRecruitProgress = currentRecruitProgress,
        _currentHireProgress = currentHireProgress,
        super(firestoreUtilData);

  // "max_submissions" field.
  int? _maxSubmissions;
  int get maxSubmissions => _maxSubmissions ?? 0;
  set maxSubmissions(int? val) => _maxSubmissions = val;

  void incrementMaxSubmissions(int amount) =>
      maxSubmissions = maxSubmissions + amount;

  bool hasMaxSubmissions() => _maxSubmissions != null;

  // "max_hires" field.
  int? _maxHires;
  int get maxHires => _maxHires ?? 0;
  set maxHires(int? val) => _maxHires = val;

  void incrementMaxHires(int amount) => maxHires = maxHires + amount;

  bool hasMaxHires() => _maxHires != null;

  // "submission_next_tier" field.
  int? _submissionNextTier;
  int get submissionNextTier => _submissionNextTier ?? 0;
  set submissionNextTier(int? val) => _submissionNextTier = val;

  void incrementSubmissionNextTier(int amount) =>
      submissionNextTier = submissionNextTier + amount;

  bool hasSubmissionNextTier() => _submissionNextTier != null;

  // "hire_next_tier" field.
  int? _hireNextTier;
  int get hireNextTier => _hireNextTier ?? 0;
  set hireNextTier(int? val) => _hireNextTier = val;

  void incrementHireNextTier(int amount) =>
      hireNextTier = hireNextTier + amount;

  bool hasHireNextTier() => _hireNextTier != null;

  // "next_submission_tier_total" field.
  int? _nextSubmissionTierTotal;
  int get nextSubmissionTierTotal => _nextSubmissionTierTotal ?? 0;
  set nextSubmissionTierTotal(int? val) => _nextSubmissionTierTotal = val;

  void incrementNextSubmissionTierTotal(int amount) =>
      nextSubmissionTierTotal = nextSubmissionTierTotal + amount;

  bool hasNextSubmissionTierTotal() => _nextSubmissionTierTotal != null;

  // "next_hire_tier_total" field.
  int? _nextHireTierTotal;
  int get nextHireTierTotal => _nextHireTierTotal ?? 0;
  set nextHireTierTotal(int? val) => _nextHireTierTotal = val;

  void incrementNextHireTierTotal(int amount) =>
      nextHireTierTotal = nextHireTierTotal + amount;

  bool hasNextHireTierTotal() => _nextHireTierTotal != null;

  // "currentRecruitProgress" field.
  double? _currentRecruitProgress;
  double get currentRecruitProgress => _currentRecruitProgress ?? 0.0;
  set currentRecruitProgress(double? val) => _currentRecruitProgress = val;

  void incrementCurrentRecruitProgress(double amount) =>
      currentRecruitProgress = currentRecruitProgress + amount;

  bool hasCurrentRecruitProgress() => _currentRecruitProgress != null;

  // "currentHireProgress" field.
  double? _currentHireProgress;
  double get currentHireProgress => _currentHireProgress ?? 0.0;
  set currentHireProgress(double? val) => _currentHireProgress = val;

  void incrementCurrentHireProgress(double amount) =>
      currentHireProgress = currentHireProgress + amount;

  bool hasCurrentHireProgress() => _currentHireProgress != null;

  static RewardStatsStruct fromMap(Map<String, dynamic> data) =>
      RewardStatsStruct(
        maxSubmissions: castToType<int>(data['max_submissions']),
        maxHires: castToType<int>(data['max_hires']),
        submissionNextTier: castToType<int>(data['submission_next_tier']),
        hireNextTier: castToType<int>(data['hire_next_tier']),
        nextSubmissionTierTotal:
            castToType<int>(data['next_submission_tier_total']),
        nextHireTierTotal: castToType<int>(data['next_hire_tier_total']),
        currentRecruitProgress:
            castToType<double>(data['currentRecruitProgress']),
        currentHireProgress: castToType<double>(data['currentHireProgress']),
      );

  static RewardStatsStruct? maybeFromMap(dynamic data) => data is Map
      ? RewardStatsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'max_submissions': _maxSubmissions,
        'max_hires': _maxHires,
        'submission_next_tier': _submissionNextTier,
        'hire_next_tier': _hireNextTier,
        'next_submission_tier_total': _nextSubmissionTierTotal,
        'next_hire_tier_total': _nextHireTierTotal,
        'currentRecruitProgress': _currentRecruitProgress,
        'currentHireProgress': _currentHireProgress,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'max_submissions': serializeParam(
          _maxSubmissions,
          ParamType.int,
        ),
        'max_hires': serializeParam(
          _maxHires,
          ParamType.int,
        ),
        'submission_next_tier': serializeParam(
          _submissionNextTier,
          ParamType.int,
        ),
        'hire_next_tier': serializeParam(
          _hireNextTier,
          ParamType.int,
        ),
        'next_submission_tier_total': serializeParam(
          _nextSubmissionTierTotal,
          ParamType.int,
        ),
        'next_hire_tier_total': serializeParam(
          _nextHireTierTotal,
          ParamType.int,
        ),
        'currentRecruitProgress': serializeParam(
          _currentRecruitProgress,
          ParamType.double,
        ),
        'currentHireProgress': serializeParam(
          _currentHireProgress,
          ParamType.double,
        ),
      }.withoutNulls;

  static RewardStatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      RewardStatsStruct(
        maxSubmissions: deserializeParam(
          data['max_submissions'],
          ParamType.int,
          false,
        ),
        maxHires: deserializeParam(
          data['max_hires'],
          ParamType.int,
          false,
        ),
        submissionNextTier: deserializeParam(
          data['submission_next_tier'],
          ParamType.int,
          false,
        ),
        hireNextTier: deserializeParam(
          data['hire_next_tier'],
          ParamType.int,
          false,
        ),
        nextSubmissionTierTotal: deserializeParam(
          data['next_submission_tier_total'],
          ParamType.int,
          false,
        ),
        nextHireTierTotal: deserializeParam(
          data['next_hire_tier_total'],
          ParamType.int,
          false,
        ),
        currentRecruitProgress: deserializeParam(
          data['currentRecruitProgress'],
          ParamType.double,
          false,
        ),
        currentHireProgress: deserializeParam(
          data['currentHireProgress'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'RewardStatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RewardStatsStruct &&
        maxSubmissions == other.maxSubmissions &&
        maxHires == other.maxHires &&
        submissionNextTier == other.submissionNextTier &&
        hireNextTier == other.hireNextTier &&
        nextSubmissionTierTotal == other.nextSubmissionTierTotal &&
        nextHireTierTotal == other.nextHireTierTotal &&
        currentRecruitProgress == other.currentRecruitProgress &&
        currentHireProgress == other.currentHireProgress;
  }

  @override
  int get hashCode => const ListEquality().hash([
        maxSubmissions,
        maxHires,
        submissionNextTier,
        hireNextTier,
        nextSubmissionTierTotal,
        nextHireTierTotal,
        currentRecruitProgress,
        currentHireProgress
      ]);
}

RewardStatsStruct createRewardStatsStruct({
  int? maxSubmissions,
  int? maxHires,
  int? submissionNextTier,
  int? hireNextTier,
  int? nextSubmissionTierTotal,
  int? nextHireTierTotal,
  double? currentRecruitProgress,
  double? currentHireProgress,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RewardStatsStruct(
      maxSubmissions: maxSubmissions,
      maxHires: maxHires,
      submissionNextTier: submissionNextTier,
      hireNextTier: hireNextTier,
      nextSubmissionTierTotal: nextSubmissionTierTotal,
      nextHireTierTotal: nextHireTierTotal,
      currentRecruitProgress: currentRecruitProgress,
      currentHireProgress: currentHireProgress,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RewardStatsStruct? updateRewardStatsStruct(
  RewardStatsStruct? rewardStats, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    rewardStats
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRewardStatsStructData(
  Map<String, dynamic> firestoreData,
  RewardStatsStruct? rewardStats,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (rewardStats == null) {
    return;
  }
  if (rewardStats.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && rewardStats.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final rewardStatsData =
      getRewardStatsFirestoreData(rewardStats, forFieldValue);
  final nestedData =
      rewardStatsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = rewardStats.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRewardStatsFirestoreData(
  RewardStatsStruct? rewardStats, [
  bool forFieldValue = false,
]) {
  if (rewardStats == null) {
    return {};
  }
  final firestoreData = mapToFirestore(rewardStats.toMap());

  // Add any Firestore field values
  rewardStats.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRewardStatsListFirestoreData(
  List<RewardStatsStruct>? rewardStatss,
) =>
    rewardStatss?.map((e) => getRewardStatsFirestoreData(e, true)).toList() ??
    [];
