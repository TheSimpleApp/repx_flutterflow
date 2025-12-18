import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/swipe_card_contact_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'swipe_widget.dart' show SwipeWidget;
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class SwipeModel extends FlutterFlowModel<SwipeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Models for SwipeCardContact dynamic component.
  late FlutterFlowDynamicModels<SwipeCardContactModel> swipeCardContactModels;
  // Stores action output result for [Backend Call - API (DELETE All Contacts)] action in DeleteIconButton widget.
  ApiCallResponse? apiResultdg0;
  // Stores action output result for [Custom Action - importContacts] action in IconButton widget.
  SyncResultStruct? importContacts;

  @override
  void initState(BuildContext context) {
    swipeableStackController = CardSwiperController();
    swipeCardContactModels =
        FlutterFlowDynamicModels(() => SwipeCardContactModel());
  }

  @override
  void dispose() {
    swipeCardContactModels.dispose();
  }
}
