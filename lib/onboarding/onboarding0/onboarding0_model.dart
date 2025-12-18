import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding0_widget.dart' show Onboarding0Widget;
import 'package:flutter/material.dart';

class Onboarding0Model extends FlutterFlowModel<Onboarding0Widget> {
  ///  Local state fields for this page.

  String? uploadedPhoto;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in VerifyButton widget.
  List<CompaniesRecord>? searchCompanyCode;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
