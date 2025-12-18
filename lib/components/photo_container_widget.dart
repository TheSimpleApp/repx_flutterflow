import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'photo_container_model.dart';
export 'photo_container_model.dart';

class PhotoContainerWidget extends StatefulWidget {
  const PhotoContainerWidget({super.key});

  @override
  State<PhotoContainerWidget> createState() => _PhotoContainerWidgetState();
}

class _PhotoContainerWidgetState extends State<PhotoContainerWidget> {
  late PhotoContainerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PhotoContainerModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 0.0,
      shape: const CircleBorder(),
      child: Container(
        width: 128.0,
        height: 128.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).alternate,
          shape: BoxShape.circle,
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Icon(
          Icons.person_rounded,
          color: FlutterFlowTheme.of(context).secondaryText,
          size: 60.0,
        ),
      ),
    );
  }
}
