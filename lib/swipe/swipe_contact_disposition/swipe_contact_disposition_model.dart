import '/components/contact_selection_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'swipe_contact_disposition_widget.dart'
    show SwipeContactDispositionWidget;
import 'package:flutter/material.dart';

class SwipeContactDispositionModel
    extends FlutterFlowModel<SwipeContactDispositionWidget> {
  ///  Local state fields for this component.

  String? selected = '';

  ///  State fields for stateful widgets in this component.

  // Model for ContactSelectionCard component.
  late ContactSelectionCardModel contactSelectionCardModel1;
  // Model for ContactSelectionCard component.
  late ContactSelectionCardModel contactSelectionCardModel2;
  // Model for ContactSelectionCard component.
  late ContactSelectionCardModel contactSelectionCardModel3;
  // Model for ContactSelectionCard component.
  late ContactSelectionCardModel contactSelectionCardModel4;
  // State field(s) for AutoTextSwitchListTile widget.
  bool? autoTextSwitchListTileValue;

  @override
  void initState(BuildContext context) {
    contactSelectionCardModel1 =
        createModel(context, () => ContactSelectionCardModel());
    contactSelectionCardModel2 =
        createModel(context, () => ContactSelectionCardModel());
    contactSelectionCardModel3 =
        createModel(context, () => ContactSelectionCardModel());
    contactSelectionCardModel4 =
        createModel(context, () => ContactSelectionCardModel());
  }

  @override
  void dispose() {
    contactSelectionCardModel1.dispose();
    contactSelectionCardModel2.dispose();
    contactSelectionCardModel3.dispose();
    contactSelectionCardModel4.dispose();
  }
}
