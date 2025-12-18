// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:permission_handler/permission_handler.dart';

/// Handles contact permission request with smart logic: - If already granted:
/// returns true - If denied but can request: requests and returns result - If
/// permanently denied: opens device settings and returns false
Future<bool> devicePermissionSettings() async {
  try {
    // Check current permission status
    final status = await Permission.contacts.status;

    print('Contact permission status: $status');

    // If already granted or limited (iOS partial access), return true
    if (status.isGranted || status.isLimited) {
      print('Contact permission already granted');
      return true;
    }

    // If permission is permanently denied, open settings
    if (status.isPermanentlyDenied) {
      print('Contact permission permanently denied - opening settings');
      await openAppSettings();
      return false; // User needs to manually enable in settings
    }

    // If restricted (iOS only - disabled by parental controls), can't do anything
    if (status.isRestricted) {
      print('Contact permission restricted by system');
      return false;
    }

    // Permission is denied but we can request it
    print('Requesting contact permission...');
    final result = await Permission.contacts.request();

    print('Contact permission request result: $result');

    // Check if permission was granted after request
    if (result.isGranted || result.isLimited) {
      print('Contact permission granted after request');
      return true;
    }

    // If user denied the request, check if it's now permanent
    if (result.isPermanentlyDenied) {
      print('Contact permission permanently denied - opening settings');
      await openAppSettings();
      return false;
    }

    // User denied but not permanently - might allow them to try again
    print('Contact permission denied (not permanent)');
    return false;
  } catch (e) {
    print('Error handling contact permission: $e');
    // On error, try to open settings as fallback
    try {
      await openAppSettings();
    } catch (settingsError) {
      print('Error opening app settings: $settingsError');
    }
    return false;
  }
}
