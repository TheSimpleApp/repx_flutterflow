import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'swipe_card_contact_model.dart';
export 'swipe_card_contact_model.dart';

class SwipeCardContactWidget extends StatefulWidget {
  const SwipeCardContactWidget({
    super.key,
    required this.contact,
  });

  final ContactsRecord? contact;

  @override
  State<SwipeCardContactWidget> createState() => _SwipeCardContactWidgetState();
}

class _SwipeCardContactWidgetState extends State<SwipeCardContactWidget> {
  late SwipeCardContactModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SwipeCardContactModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: Color(0x4C38ADEF),
            offset: Offset(
              0.0,
              0.0,
            ),
            spreadRadius: 0.5,
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).alternate,
            FlutterFlowTheme.of(context).secondaryBackground
          ],
          stops: [0.0, 0.7],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 32.0, 12.0, 32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                width: 125.0,
                height: 125.0,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: Color(0x1938ADEF),
                      offset: Offset(
                        1.0,
                        1.0,
                      ),
                      spreadRadius: 3.0,
                    )
                  ],
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).primary,
                      FlutterFlowTheme.of(context).secondary
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  shape: BoxShape.circle,
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      functions.getContactInitials(valueOrDefault<String>(
                        widget.contact?.name,
                        '??',
                      )),
                      '??',
                    ),
                    style: FlutterFlowTheme.of(context).displayMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontStyle,
                        ),
                  ),
                ),
              ),
            ),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedDefaultTextStyle(
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                    duration: Duration(milliseconds: 100),
                    curve: Curves.easeIn,
                    child: Text(
                      valueOrDefault<String>(
                        widget.contact?.name,
                        'N/A',
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Flexible(
                    child: AnimatedDefaultTextStyle(
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                      duration: Duration(milliseconds: 100),
                      curve: Curves.easeInOut,
                      child: Text(
                        valueOrDefault<String>(
                          widget.contact?.phone,
                          'Missing Phone',
                        ),
                      ),
                    ),
                  ),
                  if (valueOrDefault<bool>(
                    (widget.contact?.jobTitle != null &&
                            widget.contact?.jobTitle != '') ||
                        (widget.contact?.company != null &&
                            widget.contact?.company != ''),
                    false,
                  ))
                    Flexible(
                      child: AnimatedDefaultTextStyle(
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.outfit(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                        duration: Duration(milliseconds: 100),
                        curve: Curves.easeInOut,
                        child: Text(
                          '${widget.contact?.jobTitle != null && widget.contact?.jobTitle != '' ? widget.contact?.jobTitle : ''}${(widget.contact?.jobTitle != null && widget.contact?.jobTitle != '') && (widget.contact?.company != null && widget.contact?.company != '') ? ' • ' : ''}${widget.contact?.company != null && widget.contact?.company != '' ? widget.contact?.company : ''}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  if (widget.contact?.email != null &&
                      widget.contact?.email != '')
                    Flexible(
                      child: AnimatedDefaultTextStyle(
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.outfit(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                        duration: Duration(milliseconds: 100),
                        curve: Curves.easeInOut,
                        child: Text(
                          valueOrDefault<String>(
                            widget.contact?.email,
                            'Missing Email',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
