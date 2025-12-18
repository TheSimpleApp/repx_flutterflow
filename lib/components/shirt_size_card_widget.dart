import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'shirt_size_card_model.dart';
export 'shirt_size_card_model.dart';

class ShirtSizeCardWidget extends StatefulWidget {
  const ShirtSizeCardWidget({
    super.key,
    this.selected,
    required this.title,
    required this.subtitle,
    required this.selectAction,
  });

  final String? selected;
  final String? title;
  final String? subtitle;
  final Future Function(String selection)? selectAction;

  @override
  State<ShirtSizeCardWidget> createState() => _ShirtSizeCardWidgetState();
}

class _ShirtSizeCardWidgetState extends State<ShirtSizeCardWidget> {
  late ShirtSizeCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShirtSizeCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        HapticFeedback.lightImpact();
        await widget.selectAction?.call(
          widget.title!,
        );
      },
      child: Material(
        color: Colors.transparent,
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 100),
          curve: Curves.easeInOut,
          width: double.infinity,
          height: 80.0,
          decoration: BoxDecoration(
            color: valueOrDefault<Color>(
              widget.selected == widget.title
                  ? Color(0x1938ADEF)
                  : FlutterFlowTheme.of(context).secondaryBackground,
              Color(0x1938ADEF),
            ),
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(
              color: widget.selected == widget.title
                  ? FlutterFlowTheme.of(context).primary
                  : FlutterFlowTheme.of(context).alternate,
              width: 1.0,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.title!,
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
              ),
              Text(
                widget.subtitle!,
                style: FlutterFlowTheme.of(context).labelSmall.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelSmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelSmall.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelSmall.fontStyle,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
