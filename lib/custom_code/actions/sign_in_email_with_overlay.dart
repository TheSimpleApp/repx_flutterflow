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

Future<bool> signInEmailWithOverlay(
  BuildContext context,
  String email,
  String password,
) async {
  // Validate inputs first
  if (email.isEmpty || password.isEmpty) {
    await _showErrorOverlay(
      context,
      'Please enter both email and password',
    );
    return false;
  }

  // Validate email format
  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
    await _showErrorOverlay(
      context,
      'Please enter a valid email address',
    );
    return false;
  }

  try {
    // Attempt Firebase authentication
    final auth = FirebaseAuth.instance;
    final userCredential = await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    if (userCredential.user != null) {
      // Show success message
      await _showSuccessOverlay(context, 'Successfully signed in!');

      // Wait a moment for the success message to be visible
      await Future.delayed(Duration(milliseconds: 800));

      return true; // Return true for successful authentication
    } else {
      await _showErrorOverlay(
          context, 'Authentication failed. Please try again.');
      return false;
    }
  } on FirebaseAuthException catch (e) {
    // Check if user doesn't exist - if so, create account automatically
    if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
      // Attempt to create a new account using FlutterFlow's auth system
      return await _createAccountWithFlutterFlow(context, email, password);
    }

    // Handle other specific Firebase Auth errors
    String errorMessage;

    switch (e.code) {
      case 'invalid-email':
        errorMessage = 'The email address is invalid';
        break;
      case 'user-disabled':
        errorMessage = 'This account has been disabled';
        break;
      case 'wrong-password':
        errorMessage = 'Incorrect password';
        break;
      case 'too-many-requests':
        errorMessage = 'Too many failed attempts. Please try again later';
        break;
      case 'network-request-failed':
        errorMessage = 'Network error. Please check your connection';
        break;
      case 'operation-not-allowed':
        errorMessage = 'Email/password sign-in is not enabled';
        break;
      case 'email-already-in-use':
        errorMessage = 'This email is already registered';
        break;
      case 'weak-password':
        errorMessage = 'Password is too weak';
        break;
      case 'requires-recent-login':
        errorMessage = 'Please sign in again to continue';
        break;
      case 'account-exists-with-different-credential':
        errorMessage =
            'An account already exists with a different sign-in method';
        break;
      case 'credential-already-in-use':
        errorMessage =
            'This credential is already associated with another account';
        break;
      default:
        errorMessage = e.message ?? 'Authentication failed. Please try again.';
    }

    // Show error overlay
    await _showErrorOverlay(context, errorMessage);
    return false;
  } catch (e) {
    // Handle any other errors
    await _showErrorOverlay(
      context,
      'An unexpected error occurred. Please try again.',
    );
    return false;
  }
}

// Helper function to create account using FlutterFlow's auth system
Future<bool> _createAccountWithFlutterFlow(
  BuildContext context,
  String email,
  String password,
) async {
  try {
    // Show info overlay that account is being created
    await _showInfoOverlay(context, 'Creating new account...');

    // Create account using Firebase Auth directly
    final auth = FirebaseAuth.instance;
    final userCredential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    if (userCredential.user != null) {
      // Create the user document in Firestore using FlutterFlow's utility
      // This ensures the user document is created properly
      await maybeCreateUser(userCredential.user!);

      // Remove the info overlay
      _removeOverlay();

      // Show success message
      await _showSuccessOverlay(context, 'Account created successfully!');

      // Wait a moment for the success message to be visible
      await Future.delayed(Duration(milliseconds: 800));

      return true; // Return true for successful account creation
    } else {
      // Remove the info overlay
      _removeOverlay();

      await _showErrorOverlay(
        context,
        'Failed to create account. Please try again.',
      );
      return false;
    }
  } on FirebaseAuthException catch (e) {
    // Remove the info overlay
    _removeOverlay();

    // Handle account creation errors
    String errorMessage;

    switch (e.code) {
      case 'email-already-in-use':
        errorMessage = 'This email is already registered';
        break;
      case 'weak-password':
        errorMessage = 'Password is too weak. Use at least 6 characters';
        break;
      case 'invalid-email':
        errorMessage = 'The email address is invalid';
        break;
      case 'operation-not-allowed':
        errorMessage = 'Email/password accounts are not enabled';
        break;
      default:
        errorMessage = e.message ?? 'Failed to create account';
    }

    await _showErrorOverlay(context, errorMessage);
    return false;
  } catch (e) {
    // Remove the info overlay
    _removeOverlay();

    await _showErrorOverlay(
      context,
      'Failed to create account. Please try again.',
    );
    return false;
  }
}

// Global overlay management
OverlayEntry? _currentOverlay;
Timer? _dismissTimer;

Future<void> _showErrorOverlay(BuildContext context, String message) async {
  _removeOverlay();

  _currentOverlay = OverlayEntry(
    builder: (overlayContext) {
      return _AnimatedOverlay(
        message: message,
        isError: true,
        onDismiss: _removeOverlay,
      );
    },
  );

  if (context.mounted) {
    Overlay.of(context).insert(_currentOverlay!);
  }

  // Auto dismiss after 4 seconds
  _dismissTimer?.cancel();
  _dismissTimer = Timer(Duration(seconds: 4), () {
    _removeOverlay();
  });

  // Wait a moment for the overlay to show
  await Future.delayed(Duration(milliseconds: 100));
}

Future<void> _showSuccessOverlay(BuildContext context, String message) async {
  _removeOverlay();

  _currentOverlay = OverlayEntry(
    builder: (overlayContext) {
      return _AnimatedOverlay(
        message: message,
        isError: false,
        onDismiss: _removeOverlay,
      );
    },
  );

  if (context.mounted) {
    Overlay.of(context).insert(_currentOverlay!);
  }

  // Auto dismiss after 2 seconds for success
  _dismissTimer?.cancel();
  _dismissTimer = Timer(Duration(seconds: 2), () {
    _removeOverlay();
  });

  // Wait a moment for the overlay to show
  await Future.delayed(Duration(milliseconds: 100));
}

Future<void> _showInfoOverlay(BuildContext context, String message) async {
  _removeOverlay();

  _currentOverlay = OverlayEntry(
    builder: (overlayContext) {
      return _AnimatedOverlay(
        message: message,
        isError: false,
        onDismiss: _removeOverlay,
        isInfo: true,
      );
    },
  );

  if (context.mounted) {
    Overlay.of(context).insert(_currentOverlay!);
  }

  // Don't auto-dismiss info overlays - they get removed manually
  _dismissTimer?.cancel();

  // Wait a moment for the overlay to show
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
  final bool isInfo;

  const _AnimatedOverlay({
    Key? key,
    required this.message,
    required this.isError,
    required this.onDismiss,
    this.isInfo = false,
  }) : super(key: key);

  @override
  _AnimatedOverlayState createState() => _AnimatedOverlayState();
}

class _AnimatedOverlayState extends State<_AnimatedOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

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

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleDismiss() async {
    // Fade out animation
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
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: widget.isError
                      ? Color(0xFFDC2626)
                      : widget.isInfo
                          ? Color(0xFF2563EB)
                          : Color(0xFF16A34A),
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
                          : widget.isInfo
                              ? Icons.info_outline_rounded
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
                    if (!widget.isInfo) ...[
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
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
