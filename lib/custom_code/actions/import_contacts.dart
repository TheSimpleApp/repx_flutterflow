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

import 'index.dart'; // Imports other custom actions

import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

// Helper function to check if contact has a valid name
bool hasValidName(String name) {
  final cleanName = name.trim();

  // Must have at least one character
  if (cleanName.isEmpty) {
    return false;
  }

  // Must have at least one letter (not just numbers/symbols)
  if (!cleanName.contains(RegExp(r'[a-zA-Z]'))) {
    return false;
  }

  return true;
}

// Helper function to check if number is toll-free (1-800, 800, etc.)
bool isTollFreeNumber(String phone) {
  final digitsOnly = phone.replaceAll(RegExp(r'[^\d]'), '');

  // Toll-free area codes in North America
  final tollFreeCodes = [
    '800',
    '888',
    '877',
    '866',
    '855',
    '844',
    '833',
    '822'
  ];

  // Check if 10 digits starting with toll-free code
  if (digitsOnly.length == 10) {
    final areaCode = digitsOnly.substring(0, 3);
    return tollFreeCodes.contains(areaCode);
  }

  // Check if 11 digits (with leading 1) starting with toll-free code
  if (digitsOnly.length == 11 && digitsOnly.startsWith('1')) {
    final areaCode = digitsOnly.substring(1, 4);
    return tollFreeCodes.contains(areaCode);
  }

  return false;
}

// Helper function to format phone numbers to E.164 format (US-only)
String formatPhoneNumber(String phone) {
  final digitsOnly = phone.replaceAll(RegExp(r'[^\d]'), '');

  if (digitsOnly.length == 10) {
    return '+1$digitsOnly';
  } else if (digitsOnly.length == 11 && digitsOnly.startsWith('1')) {
    return '+$digitsOnly';
  } else {
    // Return as-is with + prefix for any other length
    return '+$digitsOnly';
  }
}

// Helper function to format address into single string
String? formatFullAddress(Address? address) {
  if (address == null) return null;

  final parts = <String>[];

  if (address.street.isNotEmpty) parts.add(address.street);
  if (address.city.isNotEmpty) parts.add(address.city);
  if (address.state.isNotEmpty) parts.add(address.state);
  if (address.postalCode.isNotEmpty) parts.add(address.postalCode);

  return parts.isEmpty ? null : parts.join(', ');
}

// Helper function to find best phone number from contact
String? findBestPhoneNumber(Contact contact) {
  if (contact.phones.isEmpty) return null;

  // Prefer mobile, then work, then any other
  // PhoneLabel is an enum, convert to string for comparison
  for (var phone in contact.phones) {
    final labelStr = phone.label.toString().toLowerCase();
    if (labelStr.contains('mobile') || labelStr.contains('cell')) {
      return phone.number;
    }
  }

  for (var phone in contact.phones) {
    final labelStr = phone.label.toString().toLowerCase();
    if (labelStr.contains('work') || labelStr.contains('office')) {
      return phone.number;
    }
  }

  // Return first phone if no preference found
  return contact.phones.first.number;
}

/// NOTE: SyncResultStruct must be created in FlutterFlow as a Custom Data
/// Type with fields: imported (int), updated (int), deleted (int), skipped
/// (int), success (bool), error (String?)
Future<SyncResultStruct> importContacts() async {
  try {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return SyncResultStruct(
        imported: 0,
        updated: 0,
        deleted: 0,
        skipped: 0,
        success: false,
        error: 'No authenticated user',
      );
    }

    final userId = currentUser.uid;
    final firestore = FirebaseFirestore.instance;
    final userRef = firestore.collection('users').doc(userId);

    print('👤 User ID: $userId');
    print('📝 User Ref: ${userRef.path}');
    print('   This will be used as userId in contacts for security rules');

    if (!await FlutterContacts.requestPermission()) {
      return SyncResultStruct(
        imported: 0,
        updated: 0,
        deleted: 0,
        skipped: 0,
        success: false,
        error: 'Contact permission denied',
      );
    }

    // Get all device contacts
    final allContacts = await FlutterContacts.getContacts(
      withProperties: true,
      withPhoto: false,
    );

    // Filter: contacts with phone numbers
    final contactsWithPhone =
        allContacts.where((c) => c.phones.isNotEmpty).toList();

    if (contactsWithPhone.isEmpty) {
      return SyncResultStruct(
        imported: 0,
        updated: 0,
        deleted: 0,
        skipped: 0,
        success: true,
        error: null,
      );
    }

    print('Found ${contactsWithPhone.length} contacts with phone numbers');

    // Build map of device contact hashes for deletion detection
    final deviceHashes = <String>{};
    final deviceHashToContact = <String, Contact>{};

    // Efficiently build map of existing contacts: phoneHash -> document reference
    // Query all contacts for this user, but only read phoneHash field to minimize data transfer
    final existingContactsQuery =
        firestore.collection('contacts').where('userId', isEqualTo: userRef);

    final existingSnapshot = await existingContactsQuery.get();
    final existingContactsMap = <String, DocumentSnapshot>{};
    final phoneHashToDocId = <String, String>{};

    // Build map of phoneHash -> document for quick lookup
    for (var doc in existingSnapshot.docs) {
      final phoneHash = doc.data()['phoneHash'] as String?;
      if (phoneHash != null) {
        existingContactsMap[phoneHash] = doc;
        phoneHashToDocId[phoneHash] = doc.id;
      }
    }

    int importedCount = 0;
    int updatedCount = 0;
    int skippedTollFree = 0;
    int skippedNoName = 0;
    var batch = firestore.batch();
    int batchCount = 0;
    final now = FieldValue.serverTimestamp();

    // Process each device contact
    for (var contact in contactsWithPhone) {
      final contactName = contact.displayName;

      // Skip contacts with no valid name
      if (!hasValidName(contactName)) {
        skippedNoName++;
        continue;
      }

      // Find best phone number
      final rawPhone = findBestPhoneNumber(contact);
      if (rawPhone == null) {
        continue;
      }

      // Skip toll-free numbers
      if (isTollFreeNumber(rawPhone)) {
        skippedTollFree++;
        continue;
      }

      final formattedPhone = formatPhoneNumber(rawPhone);
      final phoneHash = sha256.convert(utf8.encode(formattedPhone)).toString();

      // Track for deletion detection
      deviceHashes.add(phoneHash);
      deviceHashToContact[phoneHash] = contact;

      // Check if contact already exists
      final existingDoc = existingContactsMap[phoneHash];

      // Extract contact data
      final notes = contact.notes.isNotEmpty ? contact.notes.first.note : null;
      final primaryAddress =
          contact.addresses.isNotEmpty ? contact.addresses.first : null;
      final fullAddress = formatFullAddress(primaryAddress);
      final organization =
          contact.organizations.isNotEmpty ? contact.organizations.first : null;
      final company = organization?.company;
      final jobTitle = organization?.title;
      final email =
          contact.emails.isNotEmpty ? contact.emails.first.address : null;

      if (existingDoc != null) {
        // Contact exists - check if update needed
        final existingData = existingDoc.data() as Map<String, dynamic>;
        bool needsUpdate = false;

        // Compare fields (preserve status fields)
        final updateData = <String, dynamic>{
          'updatedAt': now,
        };

        if ((existingData['name'] as String? ?? '').trim() !=
            contactName.trim()) {
          updateData['name'] = contactName.trim();
          needsUpdate = true;
        }

        if ((existingData['email'] as String? ?? '') != (email ?? '')) {
          updateData['email'] = email;
          updateData['hasEmail'] = email != null && email.isNotEmpty;
          needsUpdate = true;
        }

        if ((existingData['company'] as String? ?? '') != (company ?? '')) {
          updateData['company'] = company;
          updateData['hasCompany'] = company != null && company.isNotEmpty;
          needsUpdate = true;
        }

        if ((existingData['jobTitle'] as String? ?? '') != (jobTitle ?? '')) {
          updateData['jobTitle'] = jobTitle;
          needsUpdate = true;
        }

        if ((existingData['notes'] as String? ?? '') != (notes ?? '')) {
          updateData['notes'] = notes;
          updateData['hasNotes'] = notes != null && notes.isNotEmpty;
          needsUpdate = true;
        }

        if ((existingData['address'] as String? ?? '') != (fullAddress ?? '')) {
          updateData['address'] = fullAddress;
          updateData['addressStreet'] = primaryAddress?.street;
          updateData['addressCity'] = primaryAddress?.city;
          updateData['addressState'] = primaryAddress?.state;
          updateData['addressZip'] = primaryAddress?.postalCode;
          updateData['addressCountry'] = primaryAddress?.country;
          updateData['hasAddress'] = primaryAddress != null;
          needsUpdate = true;
        }

        // Clear deletedAt if contact was restored
        if (existingData['deletedAt'] != null) {
          updateData['deletedAt'] = null;
          needsUpdate = true;
        }

        if (needsUpdate) {
          batch.update(existingDoc.reference, updateData);
          updatedCount++;
          batchCount++;
        }
      } else {
        // New contact - create it
        final contactRef = firestore.collection('contacts').doc();

        // IMPORTANT: userId must be a DocumentReference to the authenticated user's document
        // This ensures the security rule passes:
        // allow create: if request.resource.data.userId == /databases/{db}/documents/users/{request.auth.uid}
        batch.set(contactRef, {
          'userId': userRef, // DocumentReference to users/{currentUser.uid}
          'name': contactName.trim(),
          'phone': formattedPhone,
          'email': email,
          'hasPhone': true,
          'hasEmail': email != null && email.isNotEmpty,

          // Company/Organization
          'company': company,
          'jobTitle': jobTitle,
          'hasCompany': company != null && company.isNotEmpty,

          // Notes
          'notes': notes,
          'hasNotes': notes != null && notes.isNotEmpty,

          // Address - full formatted string
          'address': fullAddress,

          // Address - individual components
          'addressStreet': primaryAddress?.street,
          'addressCity': primaryAddress?.city,
          'addressState': primaryAddress?.state,
          'addressZip': primaryAddress?.postalCode,
          'addressCountry': primaryAddress?.country,
          'hasAddress': primaryAddress != null,

          // Status fields
          'isProcessed': false,
          'processedAt': null,
          'swipeDirection': null,
          'swipeResult': null,
          'prospectType': null,
          'swipedAt': null,

          // Sync fields
          'phoneHash': phoneHash,
          'importedAt': now,
          'updatedAt': now,
          'deletedAt': null,
        });

        importedCount++;
        batchCount++;
      }

      // Commit batch when it reaches 500 operations
      if (batchCount >= 500) {
        await batch.commit();
        batch = firestore.batch();
        batchCount = 0;
        print(
            'Committed batch: $importedCount imported, $updatedCount updated');
      }
    }

    // Handle deletion detection - mark contacts not in device as deleted
    final deletedCount = await _markDeletedContacts(
      firestore,
      userRef,
      deviceHashes,
      batch,
      batchCount,
    );

    // Commit final batch if there are pending operations
    if (batchCount > 0) {
      await batch.commit();
      print('Committed final batch');
    }

    final totalSkipped = skippedTollFree + skippedNoName;

    // Update user progress stats
    await firestore
        .collection('users')
        .doc(userId)
        .collection('progress')
        .doc('stats')
        .set({
      'contactsImported': importedCount,
      'contactsUpdated': updatedCount,
      'contactsDeleted': deletedCount,
      'contactsTotal': contactsWithPhone.length - totalSkipped,
      'contactsProcessed': 0,
      'lastContactSync': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    print(
        'Sync complete: $importedCount imported, $updatedCount updated, $deletedCount deleted, $totalSkipped skipped');

    return SyncResultStruct(
      imported: importedCount,
      updated: updatedCount,
      deleted: deletedCount,
      skipped: totalSkipped,
      success: true,
      error: null,
    );
  } catch (e) {
    print('Error syncing contacts: ${e.toString()}');
    return SyncResultStruct(
      imported: 0,
      updated: 0,
      deleted: 0,
      skipped: 0,
      success: false,
      error: e.toString(),
    );
  }
}

// Helper function to mark deleted contacts
Future<int> _markDeletedContacts(
  FirebaseFirestore firestore,
  DocumentReference userRef,
  Set<String> deviceHashes,
  WriteBatch batch,
  int currentBatchCount,
) async {
  // Get all contacts for this user (we'll filter deletedAt in code since Firestore doesn't support isNull directly)
  final existingContacts = await firestore
      .collection('contacts')
      .where('userId', isEqualTo: userRef)
      .get();

  int deletedCount = 0;
  int batchCount = currentBatchCount;
  var deleteBatch = batch;
  final now = FieldValue.serverTimestamp();

  for (var doc in existingContacts.docs) {
    final data = doc.data();
    final phoneHash = data['phoneHash'] as String?;
    final deletedAt = data['deletedAt'];

    // Only process contacts that aren't already marked as deleted
    if (phoneHash != null &&
        deletedAt == null &&
        !deviceHashes.contains(phoneHash)) {
      // Contact exists in DB but not on device - mark as deleted
      deleteBatch.update(doc.reference, {
        'deletedAt': now,
        'updatedAt': now,
      });
      deletedCount++;
      batchCount++;

      // Commit batch when it reaches 500 operations
      if (batchCount >= 500) {
        await deleteBatch.commit();
        deleteBatch = firestore.batch();
        batchCount = 0;
      }
    }
  }

  // Commit final deletion batch if there are pending operations
  if (batchCount > currentBatchCount && deletedCount > 0) {
    await deleteBatch.commit();
  }

  return deletedCount;
}
