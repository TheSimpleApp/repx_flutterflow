import '/flutter_flow/flutter_flow_util.dart';
import 'new_reward_tier_bottom_widget.dart' show NewRewardTierBottomWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class NewRewardTierBottomModel
    extends FlutterFlowModel<NewRewardTierBottomWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadedImage = false;
  FFUploadedFile uploadedLocalFile_uploadedImage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedImage = '';

  // State field(s) for TitleTextField widget.
  FocusNode? titleTextFieldFocusNode;
  TextEditingController? titleTextFieldTextController;
  String? Function(BuildContext, String?)?
      titleTextFieldTextControllerValidator;
  String? _titleTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Title required';
    }

    return null;
  }

  // State field(s) for DescriptionTextField widget.
  FocusNode? descriptionTextFieldFocusNode;
  TextEditingController? descriptionTextFieldTextController;
  String? Function(BuildContext, String?)?
      descriptionTextFieldTextControllerValidator;
  String? _descriptionTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Description required';
    }

    return null;
  }

  // State field(s) for AmountRequiredTextField widget.
  FocusNode? amountRequiredTextFieldFocusNode;
  TextEditingController? amountRequiredTextFieldTextController;
  late MaskTextInputFormatter amountRequiredTextFieldMask;
  String? Function(BuildContext, String?)?
      amountRequiredTextFieldTextControllerValidator;
  String? _amountRequiredTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Amount required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    titleTextFieldTextControllerValidator =
        _titleTextFieldTextControllerValidator;
    descriptionTextFieldTextControllerValidator =
        _descriptionTextFieldTextControllerValidator;
    amountRequiredTextFieldTextControllerValidator =
        _amountRequiredTextFieldTextControllerValidator;
  }

  @override
  void dispose() {
    titleTextFieldFocusNode?.dispose();
    titleTextFieldTextController?.dispose();

    descriptionTextFieldFocusNode?.dispose();
    descriptionTextFieldTextController?.dispose();

    amountRequiredTextFieldFocusNode?.dispose();
    amountRequiredTextFieldTextController?.dispose();
  }
}
