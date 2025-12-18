import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_commons/api_requests/api_manager.dart';


export 'package:ff_commons/api_requests/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Buildship Group Code

class BuildshipGroup {
  static String getBaseUrl({
    String? userId = '',
  }) =>
      'https://0d2wdz.buildship.run';
  static Map<String, String> headers = {};
  static DELETEAllContactsCall dELETEAllContactsCall = DELETEAllContactsCall();
  static NEWCompanyCall nEWCompanyCall = NEWCompanyCall();
  static RESETALLContactsCall rESETALLContactsCall = RESETALLContactsCall();
  static OnSwipeActionCall onSwipeActionCall = OnSwipeActionCall();
}

class DELETEAllContactsCall {
  Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final baseUrl = BuildshipGroup.getBaseUrl(
      userId: userId,
    );

    final ffApiRequestBody = '''
{
  "userId": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'DELETE All Contacts',
      apiUrl: '${baseUrl}/deleteAllContacts-03175ad2211a',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? deletedCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.deletedCount''',
      ));
  String? userId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.userId''',
      ));
}

class NEWCompanyCall {
  Future<ApiCallResponse> call({
    String? repxId = '',
    String? name = '',
    String? phone = '',
    String? email = '',
    String? website = '',
    String? userId = '',
  }) async {
    final baseUrl = BuildshipGroup.getBaseUrl(
      userId: userId,
    );

    final ffApiRequestBody = '''
{
  "repx_id": "${escapeStringForJson(repxId)}",
  "name": "${escapeStringForJson(name)}",
  "phone": "${escapeStringForJson(phone)}",
  "email": "${escapeStringForJson(email)}",
  "website": "${escapeStringForJson(website)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'NEW Company',
      apiUrl: '${baseUrl}/newCompany-71c6709be28d',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RESETALLContactsCall {
  Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final baseUrl = BuildshipGroup.getBaseUrl(
      userId: userId,
    );

    final ffApiRequestBody = '''
{
  "userId": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RESET ALL Contacts',
      apiUrl: '${baseUrl}/reset-all-contacts',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  int? updatedCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.updatedCount''',
      ));
}

class OnSwipeActionCall {
  Future<ApiCallResponse> call({
    String? contactId = '',
    String? userId = '',
  }) async {
    final baseUrl = BuildshipGroup.getBaseUrl(
      userId: userId,
    );

    final ffApiRequestBody = '''
{
  "userId": "${escapeStringForJson(userId)}",
  "contactId": "${escapeStringForJson(contactId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'OnSwipe Action',
      apiUrl: '${baseUrl}/onSwipe-7c736e1b5945',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Buildship Group Code

/// Start GoHighLevel Recruitomatic Group Code

class GoHighLevelRecruitomaticGroup {
  static String getBaseUrl() => 'https://services.leadconnectorhq.com/hooks';
  static Map<String, String> headers = {};
}

/// End GoHighLevel Recruitomatic Group Code

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
