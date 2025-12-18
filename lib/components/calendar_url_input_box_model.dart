import '/flutter_flow/flutter_flow_util.dart';
import 'calendar_url_input_box_widget.dart' show CalendarUrlInputBoxWidget;
import 'package:flutter/material.dart';

class CalendarUrlInputBoxModel
    extends FlutterFlowModel<CalendarUrlInputBoxWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for CalendarUrlTextField widget.
  FocusNode? calendarUrlTextFieldFocusNode;
  TextEditingController? calendarUrlTextFieldTextController;
  String? Function(BuildContext, String?)?
      calendarUrlTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    calendarUrlTextFieldFocusNode?.dispose();
    calendarUrlTextFieldTextController?.dispose();
  }
}
