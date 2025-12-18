import '/components/shirt_size_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding4_widget.dart' show Onboarding4Widget;
import 'package:flutter/material.dart';

class Onboarding4Model extends FlutterFlowModel<Onboarding4Widget> {
  ///  Local state fields for this page.

  String? uploadedPhoto;

  String? selectedShirtSize;

  ///  State fields for stateful widgets in this page.

  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel1;
  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel2;
  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel3;
  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel4;
  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel5;
  // Model for ShirtSizeCard component.
  late ShirtSizeCardModel shirtSizeCardModel6;

  @override
  void initState(BuildContext context) {
    shirtSizeCardModel1 = createModel(context, () => ShirtSizeCardModel());
    shirtSizeCardModel2 = createModel(context, () => ShirtSizeCardModel());
    shirtSizeCardModel3 = createModel(context, () => ShirtSizeCardModel());
    shirtSizeCardModel4 = createModel(context, () => ShirtSizeCardModel());
    shirtSizeCardModel5 = createModel(context, () => ShirtSizeCardModel());
    shirtSizeCardModel6 = createModel(context, () => ShirtSizeCardModel());
  }

  @override
  void dispose() {
    shirtSizeCardModel1.dispose();
    shirtSizeCardModel2.dispose();
    shirtSizeCardModel3.dispose();
    shirtSizeCardModel4.dispose();
    shirtSizeCardModel5.dispose();
    shirtSizeCardModel6.dispose();
  }
}
