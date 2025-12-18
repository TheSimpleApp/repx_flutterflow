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

import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

// Global variables to store verification state
String? _verificationId;
int? _resendToken;

Future<bool> sendPhoneOTPWithOverlay(
  BuildContext context,
  String phoneNumber,
) async {
  // Validate phone number
  if (phoneNumber.isEmpty) {
    await _showErrorOverlay(
      context,
      'Please enter your phone number',
    );
    return false;
  }

  // Use the custom convertPhone function to format the phone number
  String? formattedPhone = convertPhone(phoneNumber);

  if (formattedPhone == null || formattedPhone.isEmpty) {
    await _showErrorOverlay(
      context,
      'Please enter a valid US phone number',
    );
    return false;
  }

  try {
    // Create a completer to track success
    final completer = Completer<bool>();

    // Get Firebase Auth instance
    final auth = FirebaseAuth.instance;

    // Send OTP using Firebase Auth
    await auth.verifyPhoneNumber(
      phoneNumber: formattedPhone,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Auto-verification (Android only)
        if (!completer.isCompleted) {
          await _showSuccessOverlay(context, 'Phone verified automatically!');
          completer.complete(true);
        }
      },
      verificationFailed: (FirebaseAuthException e) {
        String errorMessage = _parsePhoneAuthError(e.code);
        if (!completer.isCompleted) {
          _showErrorOverlay(context, errorMessage);
          completer.complete(false);
        }
      },
      codeSent: (String verId, int? resendToken) async {
        // Store verification ID globally and in FFAppState
        _verificationId = verId;
        _resendToken = resendToken;

        // Store in FFAppState for FlutterFlow's built-in verify action
        FFAppState().update(() {
          FFAppState().phoneVerificationId = verId;
          FFAppState().phoneNumberForVerification = formattedPhone;
        });

        await _showSuccessOverlay(context, 'Verification code sent!');

        // Wait a moment for the message to be visible
        await Future.delayed(Duration(milliseconds: 800));

        if (!completer.isCompleted) {
          completer.complete(true);
        }
      },
      codeAutoRetrievalTimeout: (String verId) {
        // Store verification ID on timeout
        _verificationId = verId;

        FFAppState().update(() {
          FFAppState().phoneVerificationId = verId;
        });
      },
      forceResendingToken: _resendToken, // Use token if resending
    );

    // Wait for the completion or timeout
    return await completer.future.timeout(
      Duration(seconds: 65),
      onTimeout: () {
        // If timeout, check if verification ID was received
        if (_verificationId != null) {
          return true;
        }
        _showErrorOverlay(context, 'Request timed out. Please try again.');
        return false;
      },
    );
  } on FirebaseAuthException catch (e) {
    String errorMessage = _parsePhoneAuthError(e.code);
    await _showErrorOverlay(context, errorMessage);
    return false;
  } catch (e) {
    String errorMsg = e.toString().toLowerCase();
    String displayMessage = 'Failed to send verification code';

    if (errorMsg.contains('invalid-phone-number') ||
        errorMsg.contains('invalid phone')) {
      displayMessage = 'Invalid phone number format';
    } else if (errorMsg.contains('too-many-requests') ||
        errorMsg.contains('quota')) {
      displayMessage = 'Too many attempts. Please wait and try again';
    } else if (errorMsg.contains('network')) {
      displayMessage = 'Network error. Please check your connection';
    }

    await _showErrorOverlay(context, displayMessage);
    return false;
  }
}

// Helper function to get the stored verification ID
String? getStoredVerificationId() {
  return _verificationId ?? FFAppState().phoneVerificationId;
}

String _parsePhoneAuthError(String code) {
  switch (code) {
    case 'invalid-phone-number':
      return 'Invalid phone number format';
    case 'missing-phone-number':
      return 'Please enter a phone number';
    case 'quota-exceeded':
      return 'SMS quota exceeded. Please try again later';
    case 'operation-not-allowed':
      return 'Phone authentication is not enabled';
    case 'captcha-check-failed':
      return 'Verification failed. Please try again';
    case 'too-many-requests':
      return 'Too many attempts. Please wait and try again';
    case 'network-request-failed':
      return 'Network error. Please check your connection';
    case 'app-not-authorized':
      return 'App not authorized for authentication';
    case 'user-disabled':
      return 'This account has been disabled';
    case 'invalid-verification-code':
      return 'Invalid verification code';
    case 'invalid-verification-id':
      return 'Invalid verification ID';
    case 'session-expired':
      return 'Verification session expired. Please try again';
    default:
      return 'Failed to send verification code: ${code}';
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
