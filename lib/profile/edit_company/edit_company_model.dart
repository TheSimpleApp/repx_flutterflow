import '/flutter_flow/flutter_flow_util.dart';
import 'edit_company_widget.dart' show EditCompanyWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditCompanyModel extends FlutterFlowModel<EditCompanyWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadedCompanyPhoto = false;
  FFUploadedFile uploadedLocalFile_uploadedCompanyPhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedCompanyPhoto = '';

  // State field(s) for CompanyNameTextField widget.
  FocusNode? companyNameTextFieldFocusNode;
  TextEditingController? companyNameTextFieldTextController;
  String? Function(BuildContext, String?)?
      companyNameTextFieldTextControllerValidator;
  String? _companyNameTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Name is required';
    }

    return null;
  }

  // State field(s) for WebsiteTextField widget.
  FocusNode? websiteTextFieldFocusNode;
  TextEditingController? websiteTextFieldTextController;
  String? Function(BuildContext, String?)?
      websiteTextFieldTextControllerValidator;
  String? _websiteTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Website is required';
    }

    if (!RegExp(kTextValidatorWebsiteRegex).hasMatch(val)) {
      return 'Has to be a valid website.';
    }
    return null;
  }

  // State field(s) for CompanyPhoneTextField widget.
  FocusNode? companyPhoneTextFieldFocusNode;
  TextEditingController? companyPhoneTextFieldTextController;
  late MaskTextInputFormatter companyPhoneTextFieldMask;
  String? Function(BuildContext, String?)?
      companyPhoneTextFieldTextControllerValidator;
  String? _companyPhoneTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phone is required';
    }

    return null;
  }

  // State field(s) for IndustryTextField widget.
  FocusNode? industryTextFieldFocusNode;
  TextEditingController? industryTextFieldTextController;
  String? Function(BuildContext, String?)?
      industryTextFieldTextControllerValidator;
  String? _industryTextFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Industry is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    companyNameTextFieldTextControllerValidator =
        _companyNameTextFieldTextControllerValidator;
    websiteTextFieldTextControllerValidator =
        _websiteTextFieldTextControllerValidator;
    companyPhoneTextFieldTextControllerValidator =
        _companyPhoneTextFieldTextControllerValidator;
    industryTextFieldTextControllerValidator =
        _industryTextFieldTextControllerValidator;
  }

  @override
  void dispose() {
    companyNameTextFieldFocusNode?.dispose();
    companyNameTextFieldTextController?.dispose();

    websiteTextFieldFocusNode?.dispose();
    websiteTextFieldTextController?.dispose();

    companyPhoneTextFieldFocusNode?.dispose();
    companyPhoneTextFieldTextController?.dispose();

    industryTextFieldFocusNode?.dispose();
    industryTextFieldTextController?.dispose();
  }
}
