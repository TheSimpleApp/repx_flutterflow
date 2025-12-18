// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SyncResultStruct extends FFFirebaseStruct {
  SyncResultStruct({
    int? imported,
    int? updated,
    int? deleted,
    int? skipped,
    bool? success,
    String? error,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _imported = imported,
        _updated = updated,
        _deleted = deleted,
        _skipped = skipped,
        _success = success,
        _error = error,
        super(firestoreUtilData);

  // "imported" field.
  int? _imported;
  int get imported => _imported ?? 0;
  set imported(int? val) => _imported = val;

  void incrementImported(int amount) => imported = imported + amount;

  bool hasImported() => _imported != null;

  // "updated" field.
  int? _updated;
  int get updated => _updated ?? 0;
  set updated(int? val) => _updated = val;

  void incrementUpdated(int amount) => updated = updated + amount;

  bool hasUpdated() => _updated != null;

  // "deleted" field.
  int? _deleted;
  int get deleted => _deleted ?? 0;
  set deleted(int? val) => _deleted = val;

  void incrementDeleted(int amount) => deleted = deleted + amount;

  bool hasDeleted() => _deleted != null;

  // "skipped" field.
  int? _skipped;
  int get skipped => _skipped ?? 0;
  set skipped(int? val) => _skipped = val;

  void incrementSkipped(int amount) => skipped = skipped + amount;

  bool hasSkipped() => _skipped != null;

  // "success" field.
  bool? _success;
  bool get success => _success ?? true;
  set success(bool? val) => _success = val;

  bool hasSuccess() => _success != null;

  // "error" field.
  String? _error;
  String get error => _error ?? '';
  set error(String? val) => _error = val;

  bool hasError() => _error != null;

  static SyncResultStruct fromMap(Map<String, dynamic> data) =>
      SyncResultStruct(
        imported: castToType<int>(data['imported']),
        updated: castToType<int>(data['updated']),
        deleted: castToType<int>(data['deleted']),
        skipped: castToType<int>(data['skipped']),
        success: data['success'] as bool?,
        error: data['error'] as String?,
      );

  static SyncResultStruct? maybeFromMap(dynamic data) => data is Map
      ? SyncResultStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'imported': _imported,
        'updated': _updated,
        'deleted': _deleted,
        'skipped': _skipped,
        'success': _success,
        'error': _error,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'imported': serializeParam(
          _imported,
          ParamType.int,
        ),
        'updated': serializeParam(
          _updated,
          ParamType.int,
        ),
        'deleted': serializeParam(
          _deleted,
          ParamType.int,
        ),
        'skipped': serializeParam(
          _skipped,
          ParamType.int,
        ),
        'success': serializeParam(
          _success,
          ParamType.bool,
        ),
        'error': serializeParam(
          _error,
          ParamType.String,
        ),
      }.withoutNulls;

  static SyncResultStruct fromSerializableMap(Map<String, dynamic> data) =>
      SyncResultStruct(
        imported: deserializeParam(
          data['imported'],
          ParamType.int,
          false,
        ),
        updated: deserializeParam(
          data['updated'],
          ParamType.int,
          false,
        ),
        deleted: deserializeParam(
          data['deleted'],
          ParamType.int,
          false,
        ),
        skipped: deserializeParam(
          data['skipped'],
          ParamType.int,
          false,
        ),
        success: deserializeParam(
          data['success'],
          ParamType.bool,
          false,
        ),
        error: deserializeParam(
          data['error'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SyncResultStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SyncResultStruct &&
        imported == other.imported &&
        updated == other.updated &&
        deleted == other.deleted &&
        skipped == other.skipped &&
        success == other.success &&
        error == other.error;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([imported, updated, deleted, skipped, success, error]);
}

SyncResultStruct createSyncResultStruct({
  int? imported,
  int? updated,
  int? deleted,
  int? skipped,
  bool? success,
  String? error,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SyncResultStruct(
      imported: imported,
      updated: updated,
      deleted: deleted,
      skipped: skipped,
      success: success,
      error: error,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SyncResultStruct? updateSyncResultStruct(
  SyncResultStruct? syncResult, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    syncResult
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSyncResultStructData(
  Map<String, dynamic> firestoreData,
  SyncResultStruct? syncResult,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (syncResult == null) {
    return;
  }
  if (syncResult.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && syncResult.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final syncResultData = getSyncResultFirestoreData(syncResult, forFieldValue);
  final nestedData = syncResultData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = syncResult.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSyncResultFirestoreData(
  SyncResultStruct? syncResult, [
  bool forFieldValue = false,
]) {
  if (syncResult == null) {
    return {};
  }
  final firestoreData = mapToFirestore(syncResult.toMap());

  // Add any Firestore field values
  syncResult.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSyncResultListFirestoreData(
  List<SyncResultStruct>? syncResults,
) =>
    syncResults?.map((e) => getSyncResultFirestoreData(e, true)).toList() ?? [];
