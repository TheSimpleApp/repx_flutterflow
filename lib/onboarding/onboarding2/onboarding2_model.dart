import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding2_widget.dart' show Onboarding2Widget;
import 'package:flutter/material.dart';

class Onboarding2Model extends FlutterFlowModel<Onboarding2Widget> {
  ///  Local state fields for this page.

  String? uploadedPhoto;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_galleryUpload = false;
  FFUploadedFile uploadedLocalFile_galleryUpload =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_galleryUpload = '';

  bool isDataUploading_cameraUpload = false;
  FFUploadedFile uploadedLocalFile_cameraUpload =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_cameraUpload = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
