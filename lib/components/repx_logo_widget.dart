import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'repx_logo_model.dart';
export 'repx_logo_model.dart';

class RepxLogoWidget extends StatefulWidget {
  const RepxLogoWidget({super.key});

  @override
  State<RepxLogoWidget> createState() => _RepxLogoWidgetState();
}

class _RepxLogoWidgetState extends State<RepxLogoWidget> {
  late RepxLogoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RepxLogoModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 1200,
        ),
      );
      _model.color = Color(0x4C38ADEF);
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: 75.0,
      height: 75.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).alternate,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: _model.color,
            offset: Offset(
              0.0,
              0.0,
            ),
            spreadRadius: 1.0,
          )
        ],
        shape: BoxShape.circle,
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary,
        ),
      ),
      child: Image.asset(
        'assets/images/logo_1a9ce8_2048.png',
        width: 75.0,
        fit: BoxFit.cover,
      ),
    );
  }
}
