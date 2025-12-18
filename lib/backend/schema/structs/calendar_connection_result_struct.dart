// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CalendarConnectionResultStruct extends FFFirebaseStruct {
  CalendarConnectionResultStruct({
    bool? success,
    String? email,
    String? error,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _success = success,
        _email = email,
        _error = error,
        super(firestoreUtilData);

  // "success" field.
  bool? _success;
  bool get success => _success ?? false;
  set success(bool? val) => _success = val;

  bool hasSuccess() => _success != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "error" field.
  String? _error;
  String get error => _error ?? '';
  set error(String? val) => _error = val;

  bool hasError() => _error != null;

  static CalendarConnectionResultStruct fromMap(Map<String, dynamic> data) =>
      CalendarConnectionResultStruct(
        success: data['success'] as bool?,
        email: data['email'] as String?,
        error: data['error'] as String?,
      );

  static CalendarConnectionResultStruct? maybeFromMap(dynamic data) =>
      data is Map
          ? CalendarConnectionResultStruct.fromMap(data.cast<String, dynamic>())
          : null;

  Map<String, dynamic> toMap() => {
        'success': _success,
        'email': _email,
        'error': _error,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'success': serializeParam(
          _success,
          ParamType.bool,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'error': serializeParam(
          _error,
          ParamType.String,
        ),
      }.withoutNulls;

  static CalendarConnectionResultStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CalendarConnectionResultStruct(
        success: deserializeParam(
          data['success'],
          ParamType.bool,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        error: deserializeParam(
          data['error'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CalendarConnectionResultStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CalendarConnectionResultStruct &&
        success == other.success &&
        email == other.email &&
        error == other.error;
  }

  @override
  int get hashCode => const ListEquality().hash([success, email, error]);
}

CalendarConnectionResultStruct createCalendarConnectionResultStruct({
  bool? success,
  String? email,
  String? error,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CalendarConnectionResultStruct(
      success: success,
      email: email,
      error: error,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CalendarConnectionResultStruct? updateCalendarConnectionResultStruct(
  CalendarConnectionResultStruct? calendarConnectionResult, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    calendarConnectionResult
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCalendarConnectionResultStructData(
  Map<String, dynamic> firestoreData,
  CalendarConnectionResultStruct? calendarConnectionResult,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (calendarConnectionResult == null) {
    return;
  }
  if (calendarConnectionResult.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      calendarConnectionResult.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final calendarConnectionResultData = getCalendarConnectionResultFirestoreData(
      calendarConnectionResult, forFieldValue);
  final nestedData =
      calendarConnectionResultData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      calendarConnectionResult.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCalendarConnectionResultFirestoreData(
  CalendarConnectionResultStruct? calendarConnectionResult, [
  bool forFieldValue = false,
]) {
  if (calendarConnectionResult == null) {
    return {};
  }
  final firestoreData = mapToFirestore(calendarConnectionResult.toMap());

  // Add any Firestore field values
  calendarConnectionResult.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCalendarConnectionResultListFirestoreData(
  List<CalendarConnectionResultStruct>? calendarConnectionResults,
) =>
    calendarConnectionResults
        ?.map((e) => getCalendarConnectionResultFirestoreData(e, true))
        .toList() ??
    [];
