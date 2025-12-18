import '/backend/backend.dart';
import '/components/repx_logo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Home widget.
  CompaniesRecord? demo;
  // Model for RepxLogo component.
  late RepxLogoModel repxLogoModel;

  @override
  void initState(BuildContext context) {
    repxLogoModel = createModel(context, () => RepxLogoModel());
  }

  @override
  void dispose() {
    repxLogoModel.dispose();
  }
}
