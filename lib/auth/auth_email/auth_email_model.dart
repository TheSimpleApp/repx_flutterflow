import '/flutter_flow/flutter_flow_util.dart';
import 'auth_email_widget.dart' show AuthEmailWidget;
import 'package:flutter/material.dart';

class AuthEmailModel extends FlutterFlowModel<AuthEmailWidget> {
  ///  Local state fields for this component.

  bool enablePassword = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for EmailTextField widget.
  FocusNode? emailTextFieldFocusNode;
  TextEditingController? emailTextFieldTextController;
  String? Function(BuildContext, String?)?
      emailTextFieldTextControllerValidator;
  // State field(s) for PasswordTextField widget.
  FocusNode? passwordTextFieldFocusNode;
  TextEditingController? passwordTextFieldTextController;
  late bool passwordTextFieldVisibility;
  String? Function(BuildContext, String?)?
      passwordTextFieldTextControllerValidator;
  // Stores action output result for [Custom Action - signInEmailWithOverlay] action in Button widget.
  bool? loginSuccess;

  @override
  void initState(BuildContext context) {
    passwordTextFieldVisibility = false;
  }

  @override
  void dispose() {
    emailTextFieldFocusNode?.dispose();
    emailTextFieldTextController?.dispose();

    passwordTextFieldFocusNode?.dispose();
    passwordTextFieldTextController?.dispose();
  }
}
