import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String? getContactInitials(String? contactName) {
  // Handle null or empty
  if (contactName == null || contactName.isEmpty) {
    return '?';
  }

  // Clean the name - remove extra spaces and trim
  final cleanName = contactName.trim().replaceAll(RegExp(r'\s+'), ' ');

  if (cleanName.isEmpty) {
    return '?';
  }

  // Split by spaces
  final parts = cleanName.split(' ');

  // Remove empty parts
  final validParts = parts.where((p) => p.isNotEmpty).toList();

  if (validParts.isEmpty) {
    return '?';
  }

  // If we have 2+ parts (first name + last name)
  if (validParts.length >= 2) {
    final first = validParts.first[0].toUpperCase();
    final last = validParts.last[0].toUpperCase();
    return '$first$last';
  }

  // If we only have one part (single name)
  final singleName = validParts.first;
  if (singleName.length >= 2) {
    // Take first 2 characters
    return singleName.substring(0, 2).toUpperCase();
  } else {
    // Single character name
    return singleName[0].toUpperCase();
  }
}

String? convertPhone(String phone) {
  // converts a phone number from any format to +1########## format

  // Handle null or empty input
  if (phone.isEmpty) {
    return null;
  }

  // Remove all non-digit characters (spaces, dashes, parentheses, etc.)
  String digits = phone.replaceAll(RegExp(r'\D'), '');

  // Handle different cases:

  // Case 1: Already in correct format with + prefix (e.g., "+14155552671")
  if (phone.startsWith('+1') && digits.length == 11 && digits.startsWith('1')) {
    return '+$digits';
  }

  // Case 2: Has country code but missing + (e.g., "14155552671")
  if (digits.length == 11 && digits.startsWith('1')) {
    return '+$digits';
  }

  // Case 3: Standard 10-digit US number (e.g., "4155552671", "(415) 555-2671", "415-555-2671")
  if (digits.length == 10) {
    // Validate that it's a valid US number (first digit shouldn't be 0 or 1)
    if (digits[0] != '0' && digits[0] != '1') {
      return '+1$digits';
    }
    return null; // Invalid US number
  }

  // Case 4: International format with 00 prefix (e.g., "0014155552671")
  if (digits.startsWith('00') && digits.length == 13) {
    // Remove the '00' and check if it's a US number
    String withoutPrefix = digits.substring(2);
    if (withoutPrefix.startsWith('1') && withoutPrefix.length == 11) {
      return '+$withoutPrefix';
    }
  }

  // Case 5: Number with extensions or extra digits - take first 10 or 11 valid digits
  if (digits.length > 11) {
    if (digits.startsWith('1') && digits.length >= 11) {
      return '+${digits.substring(0, 11)}';
    } else if (digits.length >= 10) {
      return '+1${digits.substring(0, 10)}';
    }
  }

  // Invalid phone number format
  return null;
}

DocumentReference? textToDocId(String id) {
  // convert 'id' which is id of a document, return companies doc reference
  return FirebaseFirestore.instance.collection('companies').doc(id);
}
