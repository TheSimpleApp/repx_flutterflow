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
import 'dart:async';

Future<bool> verifyPhoneOTPWithOverlay(
  BuildContext context,
  String smsCode,
  String phoneNumber,
) async {
  // Validate SMS code
  if (smsCode.isEmpty || smsCode.length != 6) {
    await _showErrorOverlay(
      context,
      'Please enter a valid 6-digit code',
    );
    return false;
  }

  // Get verification ID from FFAppState
  String? verificationId = FFAppState().phoneVerificationId;

  if (verificationId == null || verificationId.isEmpty) {
    await _showErrorOverlay(
      context,
      'Verification session expired. Please request a new code',
    );
    return false;
  }

  // Format phone number
  String? formattedPhone = convertPhone(phoneNumber);
  if (formattedPhone == null) {
    await _showErrorOverlay(
      context,
      'Invalid phone number format',
    );
    return false;
  }

  try {
    // Get Firebase instances
    final auth = FirebaseAuth.instance;
    final firestore = FirebaseFirestore.instance;

    // Create phone credential
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    // Sign in with credential
    UserCredential userCredential = await auth.signInWithCredential(credential);
    User? user = userCredential.user;

    if (user == null) {
      await _showErrorOverlay(context, 'Authentication failed');
      return false;
    }

    // Check if user document exists
    DocumentSnapshot userDoc =
        await firestore.collection('users').doc(user.uid).get();

    if (!userDoc.exists) {
      // Create new user document
      await firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'phone_number': formattedPhone,
        'email': user.email ?? '',
        'display_name': user.displayName ?? '',
        'photo_url': user.photoURL ?? '',
        'created_time': FieldValue.serverTimestamp(),
        'is_onboarded': false,
      });
    } else {
      // Update existing user with phone number
      await firestore.collection('users').doc(user.uid).update({
        'phone_number': formattedPhone,
        'last_active_time': FieldValue.serverTimestamp(),
      });
    }

    // Clear verification state
    FFAppState().update(() {
      FFAppState().phoneVerificationId = '';
      FFAppState().phoneNumberForVerification = '';
    });

    await _showSuccessOverlay(context, 'Phone verified successfully!');
    await Future.delayed(Duration(milliseconds: 800));

    return true;
  } on FirebaseAuthException catch (e) {
    String errorMessage = _parseVerifyError(e.code);
    await _showErrorOverlay(context, errorMessage);
    return false;
  } catch (e) {
    await _showErrorOverlay(
      context,
      'Verification failed. Please try again',
    );
    return false;
  }
}

String _parseVerifyError(String code) {
  switch (code) {
    case 'invalid-verification-code':
      return 'Invalid verification code. Please try again';
    case 'invalid-verification-id':
      return 'Verification session expired. Please request a new code';
    case 'session-expired':
      return 'Session expired. Please request a new code';
    case 'code-expired':
      return 'Code expired. Please request a new code';
    default:
      return 'Verification failed: ${code}';
  }
}

// Global overlay management
OverlayEntry? _currentOverlay;
Timer? _dismissTimer;

Future<void> _showErrorOverlay(BuildContext context, String message) async {
  _removeOverlay();

  if (!context.mounted) return;

  _currentOverlay = OverlayEntry(
    builder: (overlayContext) {
      return _AnimatedOverlay(
        message: message,
        isError: true,
        onDismiss: _removeOverlay,
      );
    },
  );

  Overlay.of(context).insert(_currentOverlay!);

  _dismissTimer?.cancel();
  _dismissTimer = Timer(Duration(seconds: 4), () {
    _removeOverlay();
  });

  await Future.delayed(Duration(milliseconds: 100));
}

Future<void> _showSuccessOverlay(BuildContext context, String message) async {
  _removeOverlay();

  if (!context.mounted) return;

  _currentOverlay = OverlayEntry(
    builder: (overlayContext) {
      return _AnimatedOverlay(
        message: message,
        isError: false,
        onDismiss: _removeOverlay,
      );
    },
  );

  Overlay.of(context).insert(_currentOverlay!);

  _dismissTimer?.cancel();
  _dismissTimer = Timer(Duration(seconds: 2), () {
    _removeOverlay();
  });

  await Future.delayed(Duration(milliseconds: 100));
}

void _removeOverlay() {
  _currentOverlay?.remove();
  _currentOverlay = null;
  _dismissTimer?.cancel();
  _dismissTimer = null;
}

// Animated Overlay Widget
class _AnimatedOverlay extends StatefulWidget {
  final String message;
  final bool isError;
  final VoidCallback onDismiss;

  const _AnimatedOverlay({
    Key? key,
    required this.message,
    required this.isError,
    required this.onDismiss,
  }) : super(key: key);

  @override
  _AnimatedOverlayState createState() => _AnimatedOverlayState();
}

class _AnimatedOverlayState extends State<_AnimatedOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: Offset(0.0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleDismiss() async {
    await _controller.reverse();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 20,
      left: 16,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: widget.isError ? Color(0xFFDC2626) : Color(0xFF16A34A),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    widget.isError
                        ? Icons.error_outline_rounded
                        : Icons.check_circle_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: _handleDismiss,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.close,
                        color: Colors.white.withOpacity(0.8),
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
