import '/components/role_selection_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding3_widget.dart' show Onboarding3Widget;
import 'package:flutter/material.dart';

class Onboarding3Model extends FlutterFlowModel<Onboarding3Widget> {
  ///  Local state fields for this page.

  String? uploadedPhoto;

  String? selectedRole;

  ///  State fields for stateful widgets in this page.

  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel1;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel2;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel3;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel4;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel5;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel6;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel7;
  // Model for RoleSelectionCard component.
  late RoleSelectionCardModel roleSelectionCardModel8;
  // State field(s) for CustomTitleTextField widget.
  FocusNode? customTitleTextFieldFocusNode;
  TextEditingController? customTitleTextFieldTextController;
  String? Function(BuildContext, String?)?
      customTitleTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    roleSelectionCardModel1 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel2 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel3 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel4 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel5 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel6 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel7 =
        createModel(context, () => RoleSelectionCardModel());
    roleSelectionCardModel8 =
        createModel(context, () => RoleSelectionCardModel());
  }

  @override
  void dispose() {
    roleSelectionCardModel1.dispose();
    roleSelectionCardModel2.dispose();
    roleSelectionCardModel3.dispose();
    roleSelectionCardModel4.dispose();
    roleSelectionCardModel5.dispose();
    roleSelectionCardModel6.dispose();
    roleSelectionCardModel7.dispose();
    roleSelectionCardModel8.dispose();
    customTitleTextFieldFocusNode?.dispose();
    customTitleTextFieldTextController?.dispose();
  }
}
