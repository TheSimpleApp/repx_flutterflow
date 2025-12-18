import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/contact_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pipeline_widget.dart' show PipelineWidget;
import 'package:flutter/material.dart';

class PipelineModel extends FlutterFlowModel<PipelineWidget> {
  ///  Local state fields for this page.

  List<ContactsRecord> searchResults = [];
  void addToSearchResults(ContactsRecord item) => searchResults.add(item);
  void removeFromSearchResults(ContactsRecord item) =>
      searchResults.remove(item);
  void removeAtIndexFromSearchResults(int index) =>
      searchResults.removeAt(index);
  void insertAtIndexInSearchResults(int index, ContactsRecord item) =>
      searchResults.insert(index, item);
  void updateSearchResultsAtIndex(
          int index, Function(ContactsRecord) updateFn) =>
      searchResults[index] = updateFn(searchResults[index]);

  ///  State fields for stateful widgets in this page.

  // Models for ContactCard dynamic component.
  late FlutterFlowDynamicModels<ContactCardModel> contactCardModels;
  // Stores action output result for [Backend Call - API (RESET ALL Contacts)] action in ResetIconButton widget.
  ApiCallResponse? apiResulttwx;
  // State field(s) for SearchTextField widget.
  FocusNode? searchTextFieldFocusNode;
  TextEditingController? searchTextFieldTextController;
  String? Function(BuildContext, String?)?
      searchTextFieldTextControllerValidator;
  List<ContactsRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {
    contactCardModels = FlutterFlowDynamicModels(() => ContactCardModel());
  }

  @override
  void dispose() {
    contactCardModels.dispose();
    searchTextFieldFocusNode?.dispose();
    searchTextFieldTextController?.dispose();
  }
}
