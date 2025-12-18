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

import 'dart:math';

Future<int> generateInviteCode() async {
  try {
    // Fetch all companies documents
    final companiesSnapshot =
        await FirebaseFirestore.instance.collection('companies').get();

    // Extract all existing invite codes
    Set<int> existingCodes = {};
    for (var doc in companiesSnapshot.docs) {
      final data = doc.data();
      if (data.containsKey('invite_code') && data['invite_code'] != null) {
        // Handle both int and String types
        final inviteCode = data['invite_code'];
        if (inviteCode is int) {
          existingCodes.add(inviteCode);
        } else if (inviteCode is String) {
          try {
            existingCodes.add(int.parse(inviteCode));
          } catch (e) {
            // Skip if cannot parse
          }
        }
      }
    }

    // Generate a unique 6-digit code
    Random random = Random();
    int newCode;
    int attempts = 0;
    const maxAttempts = 10000; // Prevent infinite loop

    do {
      // Generate random 6-digit number (100000 to 999999)
      newCode = 100000 + random.nextInt(900000);
      attempts++;

      if (attempts >= maxAttempts) {
        // If we can't find a unique code after many attempts,
        // there might be too many existing codes
        throw Exception('Unable to generate unique invite code');
      }
    } while (existingCodes.contains(newCode));

    return newCode;
  } catch (e) {
    // Log error for debugging
    print('Error generating invite code: $e');

    // Return a fallback random code if there's an error
    // This ensures the function doesn't fail completely
    Random random = Random();
    return 100000 + random.nextInt(900000);
  }
}
