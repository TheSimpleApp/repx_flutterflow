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

/// Calculates reward tier statistics for the current user Returns max tier
/// amounts and next tier amounts for submissions and hires
Future<RewardStatsStruct> getRewardStats() async {
  try {
    // Get authenticated user
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      print('No authenticated user');
      return RewardStatsStruct(
        maxSubmissions: 0,
        maxHires: 0,
        submissionNextTier: 0,
        hireNextTier: 0,
        nextSubmissionTierTotal: 0,
        nextHireTierTotal: 0,
        currentRecruitProgress: 0.0,
        currentHireProgress: 0.0,
      );
    }

    final firestore = FirebaseFirestore.instance;

    // Get user document
    final userDoc =
        await firestore.collection('users').doc(currentUser.uid).get();
    if (!userDoc.exists) {
      print('User document not found');
      return RewardStatsStruct(
        maxSubmissions: 0,
        maxHires: 0,
        submissionNextTier: 0,
        hireNextTier: 0,
        nextSubmissionTierTotal: 0,
        nextHireTierTotal: 0,
        currentRecruitProgress: 0.0,
        currentHireProgress: 0.0,
      );
    }

    final userData = userDoc.data()!;
    final companyRef = userData['company'] as DocumentReference?;
    final userRecruitsSubmitted = userData['recruits_submitted'] as int? ?? 0;
    final userRecruitsHired = userData['recruits_hired'] as int? ?? 0;

    if (companyRef == null) {
      print('User has no company reference');
      return RewardStatsStruct(
        maxSubmissions: 0,
        maxHires: 0,
        submissionNextTier: 0,
        hireNextTier: 0,
        nextSubmissionTierTotal: 0,
        nextHireTierTotal: 0,
        currentRecruitProgress: 0.0,
        currentHireProgress: 0.0,
      );
    }

    print('Querying rewards for company: ${companyRef.path}');
    print(
        'User stats - Submissions: $userRecruitsSubmitted, Hires: $userRecruitsHired');

    // Get all rewards for this company (will sort in code to avoid needing index)
    final allRewards = await firestore
        .collection('company_reward_tiers')
        .where('company', isEqualTo: companyRef)
        .get();

    print('Total reward tiers found: ${allRewards.docs.length}');
    for (var doc in allRewards.docs) {
      print(
          'Reward: type=${doc.data()['type']}, amount=${doc.data()['amount']}');
    }

    // Filter and sort submission rewards in code
    final submissionRewardsDocs = allRewards.docs.where((doc) {
      final data = doc.data();
      final type = data['type'];
      // Handle both string and enum storage
      return type == 'SUBMISSION' ||
          type == RewardTierType.SUBMISSION ||
          (type is String && type.toUpperCase() == 'SUBMISSION');
    }).toList();

    // Sort by amount ascending
    submissionRewardsDocs.sort((a, b) {
      final amountA = a.data()['amount'] as int? ?? 0;
      final amountB = b.data()['amount'] as int? ?? 0;
      return amountA.compareTo(amountB);
    });

    print('Submission rewards found: ${submissionRewardsDocs.length}');

    // Filter and sort hire rewards in code
    final hireRewardsDocs = allRewards.docs.where((doc) {
      final data = doc.data();
      final type = data['type'];
      // Handle both string and enum storage
      return type == 'HIRE' ||
          type == RewardTierType.HIRE ||
          (type is String && type.toUpperCase() == 'HIRE');
    }).toList();

    // Sort by amount ascending
    hireRewardsDocs.sort((a, b) {
      final amountA = a.data()['amount'] as int? ?? 0;
      final amountB = b.data()['amount'] as int? ?? 0;
      return amountA.compareTo(amountB);
    });

    print('Hire rewards found: ${hireRewardsDocs.length}');

    // Calculate submission stats
    int maxSubmissions = 0;
    int submissionNextTier = 0;
    int nextSubmissionTierTotal = 0;
    double currentRecruitProgress = 0.0;

    if (submissionRewardsDocs.isNotEmpty) {
      // Max is the last document (highest amount) - already sorted ascending
      maxSubmissions = submissionRewardsDocs.last.data()['amount'] as int? ?? 0;

      // Find current tier (highest tier user has reached) and next tier
      int currentTier = 0;
      for (var doc in submissionRewardsDocs) {
        final tierAmount = doc.data()['amount'] as int? ?? 0;
        if (tierAmount <= userRecruitsSubmitted) {
          currentTier =
              tierAmount; // Update current tier if user has reached it
        } else {
          // Found next tier above user's current submissions
          nextSubmissionTierTotal = tierAmount; // Total needed for next tier
          submissionNextTier =
              tierAmount - userRecruitsSubmitted; // Remaining to reach tier
          break;
        }
      }

      // If no next tier found, user is at or above max
      if (nextSubmissionTierTotal == 0) {
        nextSubmissionTierTotal = maxSubmissions;
        submissionNextTier = 0; // Already at max, nothing more needed
        currentRecruitProgress = 1.0; // 100% progress at max tier
      } else {
        // Calculate progress percentage: (current - currentTier) / (nextTier - currentTier)
        final tierRange = nextSubmissionTierTotal - currentTier;
        if (tierRange > 0) {
          currentRecruitProgress =
              (userRecruitsSubmitted - currentTier) / tierRange;
          // Clamp between 0.0 and 1.0
          if (currentRecruitProgress > 1.0) currentRecruitProgress = 1.0;
          if (currentRecruitProgress < 0.0) currentRecruitProgress = 0.0;
        } else {
          currentRecruitProgress = 1.0;
        }
      }
    }

    // Calculate hire stats
    int maxHires = 0;
    int hireNextTier = 0;
    int nextHireTierTotal = 0;
    double currentHireProgress = 0.0;

    if (hireRewardsDocs.isNotEmpty) {
      // Max is the last document (highest amount) - already sorted ascending
      maxHires = hireRewardsDocs.last.data()['amount'] as int? ?? 0;

      // Find current tier (highest tier user has reached) and next tier
      int currentTier = 0;
      for (var doc in hireRewardsDocs) {
        final tierAmount = doc.data()['amount'] as int? ?? 0;
        if (tierAmount <= userRecruitsHired) {
          currentTier =
              tierAmount; // Update current tier if user has reached it
        } else {
          // Found next tier above user's current hires
          nextHireTierTotal = tierAmount; // Total needed for next tier
          hireNextTier = tierAmount - userRecruitsHired; // Remaining to reach
          break;
        }
      }

      // If no next tier found, user is at or above max
      if (nextHireTierTotal == 0) {
        nextHireTierTotal = maxHires;
        hireNextTier = 0; // Already at max, nothing more needed
        currentHireProgress = 1.0; // 100% progress at max tier
      } else {
        // Calculate progress percentage: (current - currentTier) / (nextTier - currentTier)
        final tierRange = nextHireTierTotal - currentTier;
        if (tierRange > 0) {
          currentHireProgress = (userRecruitsHired - currentTier) / tierRange;
          // Clamp between 0.0 and 1.0
          if (currentHireProgress > 1.0) currentHireProgress = 1.0;
          if (currentHireProgress < 0.0) currentHireProgress = 0.0;
        } else {
          currentHireProgress = 1.0;
        }
      }
    }

    print('Reward Stats Calculated:');
    print(
        '- User submissions: $userRecruitsSubmitted / Next tier: $submissionNextTier more needed / Next tier total: $nextSubmissionTierTotal / Max: $maxSubmissions / Progress: ${(currentRecruitProgress * 100).toStringAsFixed(1)}%');
    print(
        '- User hires: $userRecruitsHired / Next tier: $hireNextTier more needed / Next tier total: $nextHireTierTotal / Max: $maxHires / Progress: ${(currentHireProgress * 100).toStringAsFixed(1)}%');

    return RewardStatsStruct(
      maxSubmissions: maxSubmissions,
      maxHires: maxHires,
      submissionNextTier: submissionNextTier, // Amount remaining to next tier
      hireNextTier: hireNextTier, // Amount remaining to next tier
      nextSubmissionTierTotal:
          nextSubmissionTierTotal, // Total amount of next tier
      nextHireTierTotal: nextHireTierTotal, // Total amount of next tier
      currentRecruitProgress:
          currentRecruitProgress, // Progress percentage (0.0-1.0)
      currentHireProgress: currentHireProgress, // Progress percentage (0.0-1.0)
    );
  } catch (e) {
    print('Error calculating reward stats: ${e.toString()}');
    return RewardStatsStruct(
      maxSubmissions: 0,
      maxHires: 0,
      submissionNextTier: 0,
      hireNextTier: 0,
      nextSubmissionTierTotal: 0,
      nextHireTierTotal: 0,
      currentRecruitProgress: 0.0,
      currentHireProgress: 0.0,
    );
  }
}
