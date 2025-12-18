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

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Link/merge accounts after authentication is complete Call this AFTER user
/// successfully signs in with any method
Future<String> linkOrMergeAccounts() async {
  try {
    final auth = FirebaseAuth.instance;
    final firestore = FirebaseFirestore.instance;

    // Get current authenticated user
    User? currentUser = auth.currentUser;

    if (currentUser == null) {
      return 'error:No user authenticated';
    }

    // Get user's phone and email
    String? userPhone = currentUser.phoneNumber;
    String? userEmail = currentUser.email;

    // Normalize
    String? normalizedPhone;
    String? normalizedEmail;

    if (userPhone != null && userPhone.isNotEmpty) {
      normalizedPhone = convertPhone(userPhone);
    }

    if (userEmail != null && userEmail.isNotEmpty) {
      normalizedEmail = userEmail.trim().toLowerCase();
    }

    // Search for existing user documents with matching phone or email
    DocumentSnapshot? existingDoc;
    String? existingUserId;

    // Get all users to check for matches
    QuerySnapshot allUsers = await firestore.collection('users').get();

    for (var doc in allUsers.docs) {
      // Skip current user's doc
      if (doc.id == currentUser.uid) continue;

      var data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;

      // Check phone match
      if (normalizedPhone != null && data.containsKey('phone_number')) {
        String? docPhone = data['phone_number'] as String?;
        if (docPhone != null && docPhone.isNotEmpty) {
          String? normalizedDocPhone = convertPhone(docPhone);
          if (normalizedDocPhone == normalizedPhone) {
            existingDoc = doc;
            existingUserId = doc.id;
            break;
          }
        }
      }

      // Check email match
      if (existingDoc == null &&
          normalizedEmail != null &&
          data.containsKey('email')) {
        String? docEmail = data['email'] as String?;
        if (docEmail != null && docEmail.isNotEmpty) {
          String normalizedDocEmail = docEmail.trim().toLowerCase();
          if (normalizedDocEmail == normalizedEmail) {
            existingDoc = doc;
            existingUserId = doc.id;
            break;
          }
        }
      }
    }

    // Get current user's doc
    DocumentSnapshot currentUserDoc =
        await firestore.collection('users').doc(currentUser.uid).get();

    if (existingDoc != null && existingUserId != null) {
      // Found a matching account - merge the data
      var existingData = existingDoc.data() as Map<String, dynamic>;
      var currentData = currentUserDoc.exists
          ? (currentUserDoc.data() as Map<String, dynamic>?) ?? {}
          : {};

      // Merge data (keep existing data, add new auth info)
      Map<String, dynamic> mergedData = {
        ...existingData,
        'uid': currentUser.uid,
        'phone_number': normalizedPhone ?? existingData['phone_number'] ?? '',
        'email': normalizedEmail ?? existingData['email'] ?? '',
        'display_name':
            currentUser.displayName ?? existingData['display_name'] ?? '',
        'photo_url': currentUser.photoURL ?? existingData['photo_url'] ?? '',
        'last_active_time': FieldValue.serverTimestamp(),
      };

      // Update current user's document with merged data
      await firestore.collection('users').doc(currentUser.uid).set(
            mergedData,
            SetOptions(merge: true),
          );

      // Optionally delete the old document if you want to clean up
      // await firestore.collection('users').doc(existingUserId).delete();

      return 'success:accounts_merged';
    } else {
      // No existing account found - just update current user's doc
      Map<String, dynamic> userData = {
        'uid': currentUser.uid,
        'phone_number': normalizedPhone ?? '',
        'email': normalizedEmail ?? '',
        'display_name': currentUser.displayName ?? '',
        'photo_url': currentUser.photoURL ?? '',
        'last_active_time': FieldValue.serverTimestamp(),
      };

      // Add created_time only if document doesn't exist
      if (!currentUserDoc.exists) {
        userData['created_time'] = FieldValue.serverTimestamp();
      }

      await firestore.collection('users').doc(currentUser.uid).set(
            userData,
            SetOptions(merge: true),
          );

      return 'success:no_merge_needed';
    }
  } on FirebaseAuthException catch (e) {
    return 'error:${e.code}';
  } catch (e) {
    return 'error:${e.toString()}';
  }
}
