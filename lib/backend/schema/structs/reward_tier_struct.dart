// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RewardTierStruct extends FFFirebaseStruct {
  RewardTierStruct({
    RewardTierStruct? type,
    int? tier,
    String? title,

    /// Maximum 32 characters
    String? subtitle,
    String? image,

    /// Amount required to complete tier
    int? requirement,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _type = type,
        _tier = tier,
        _title = title,
        _subtitle = subtitle,
        _image = image,
        _requirement = requirement,
        super(firestoreUtilData);

  // "type" field.
  RewardTierStruct? _type;
  RewardTierStruct get type => _type ?? RewardTierStruct();
  set type(RewardTierStruct? val) => _type = val;

  void updateType(Function(RewardTierStruct) updateFn) {
    updateFn(_type ??= RewardTierStruct());
  }

  bool hasType() => _type != null;

  // "tier" field.
  int? _tier;
  int get tier => _tier ?? 1;
  set tier(int? val) => _tier = val;

  void incrementTier(int amount) => tier = tier + amount;

  bool hasTier() => _tier != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "subtitle" field.
  String? _subtitle;
  String get subtitle => _subtitle ?? '';
  set subtitle(String? val) => _subtitle = val;

  bool hasSubtitle() => _subtitle != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "requirement" field.
  int? _requirement;
  int get requirement => _requirement ?? 0;
  set requirement(int? val) => _requirement = val;

  void incrementRequirement(int amount) => requirement = requirement + amount;

  bool hasRequirement() => _requirement != null;

  static RewardTierStruct fromMap(Map<String, dynamic> data) =>
      RewardTierStruct(
        type: data['type'] is RewardTierStruct
            ? data['type']
            : RewardTierStruct.maybeFromMap(data['type']),
        tier: castToType<int>(data['tier']),
        title: data['title'] as String?,
        subtitle: data['subtitle'] as String?,
        image: data['image'] as String?,
        requirement: castToType<int>(data['requirement']),
      );

  static RewardTierStruct? maybeFromMap(dynamic data) => data is Map
      ? RewardTierStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'type': _type?.toMap(),
        'tier': _tier,
        'title': _title,
        'subtitle': _subtitle,
        'image': _image,
        'requirement': _requirement,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.DataStruct,
        ),
        'tier': serializeParam(
          _tier,
          ParamType.int,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'subtitle': serializeParam(
          _subtitle,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'requirement': serializeParam(
          _requirement,
          ParamType.int,
        ),
      }.withoutNulls;

  static RewardTierStruct fromSerializableMap(Map<String, dynamic> data) =>
      RewardTierStruct(
        type: deserializeStructParam(
          data['type'],
          ParamType.DataStruct,
          false,
          structBuilder: RewardTierStruct.fromSerializableMap,
        ),
        tier: deserializeParam(
          data['tier'],
          ParamType.int,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        subtitle: deserializeParam(
          data['subtitle'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        requirement: deserializeParam(
          data['requirement'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'RewardTierStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RewardTierStruct &&
        type == other.type &&
        tier == other.tier &&
        title == other.title &&
        subtitle == other.subtitle &&
        image == other.image &&
        requirement == other.requirement;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([type, tier, title, subtitle, image, requirement]);
}

RewardTierStruct createRewardTierStruct({
  RewardTierStruct? type,
  int? tier,
  String? title,
  String? subtitle,
  String? image,
  int? requirement,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RewardTierStruct(
      type: type ?? (clearUnsetFields ? RewardTierStruct() : null),
      tier: tier,
      title: title,
      subtitle: subtitle,
      image: image,
      requirement: requirement,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RewardTierStruct? updateRewardTierStruct(
  RewardTierStruct? rewardTier, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    rewardTier
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRewardTierStructData(
  Map<String, dynamic> firestoreData,
  RewardTierStruct? rewardTier,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (rewardTier == null) {
    return;
  }
  if (rewardTier.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && rewardTier.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final rewardTierData = getRewardTierFirestoreData(rewardTier, forFieldValue);
  final nestedData = rewardTierData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = rewardTier.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRewardTierFirestoreData(
  RewardTierStruct? rewardTier, [
  bool forFieldValue = false,
]) {
  if (rewardTier == null) {
    return {};
  }
  final firestoreData = mapToFirestore(rewardTier.toMap());

  // Handle nested data for "type" field.
  addRewardTierStructData(
    firestoreData,
    rewardTier.hasType() ? rewardTier.type : null,
    'type',
    forFieldValue,
  );

  // Add any Firestore field values
  rewardTier.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRewardTierListFirestoreData(
  List<RewardTierStruct>? rewardTiers,
) =>
    rewardTiers?.map((e) => getRewardTierFirestoreData(e, true)).toList() ?? [];
