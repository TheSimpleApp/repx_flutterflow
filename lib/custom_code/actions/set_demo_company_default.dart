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

import 'index.dart'; // Imports other custom actions

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Ensures user has a company reference - sets to demo company if missing
/// Demo company: companies/890AVlvdZVmXnwuNYbLU
Future<bool> setDemoCompanyDefault() async {
  try {
    print('=== setUserCompany: Starting ===');

    // Get authenticated user
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      print('ERROR: No authenticated user');
      return false;
    }

    print('User ID: ${currentUser.uid}');

    final firestore = FirebaseFirestore.instance;
    final userId = currentUser.uid;

    // Get user document to check current company
    print('Fetching user document...');
    final userDoc = await firestore.collection('users').doc(userId).get();

    if (!userDoc.exists) {
      print('ERROR: User document does not exist for ID: $userId');
      return false;
    }

    print('User document found');
    final userData = userDoc.data();

    // Check if company field exists and has a value
    final hasCompanyField = userData?.containsKey('company') ?? false;
    final existingCompany = userData?['company'] as DocumentReference?;

    print('Has company field: $hasCompanyField');
    print('Company value: $existingCompany');

    // If user already has a company reference, no action needed
    if (existingCompany != null) {
      print('✓ User already has company: ${existingCompany.path}');
      return true;
    }

    // User doesn't have a company (null or missing) - set to demo company
    print('! User has no company - setting to demo company');
    final demoCompanyRef = firestore.doc('companies/890AVlvdZVmXnwuNYbLU');

    print('Updating user document with company reference...');
    await firestore.collection('users').doc(userId).update({
      'company': demoCompanyRef,
    });

    print('✓ Successfully set company to: ${demoCompanyRef.path}');

    // Verify the update
    final updatedUserDoc =
        await firestore.collection('users').doc(userId).get();
    final updatedCompany =
        updatedUserDoc.data()?['company'] as DocumentReference?;
    print('Verification - Company now set to: ${updatedCompany?.path}');

    return true;
  } catch (e, stackTrace) {
    print('ERROR setting user company: ${e.toString()}');
    print('Stack trace: $stackTrace');
    return false;
  }
}
