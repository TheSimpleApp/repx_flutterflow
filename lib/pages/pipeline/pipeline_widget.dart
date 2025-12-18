import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/contact_card_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:text_search/text_search.dart';
import 'pipeline_model.dart';
export 'pipeline_model.dart';

class PipelineWidget extends StatefulWidget {
  const PipelineWidget({super.key});

  static String routeName = 'Pipeline';
  static String routePath = '/pipeline';

  @override
  State<PipelineWidget> createState() => _PipelineWidgetState();
}

class _PipelineWidgetState extends State<PipelineWidget>
    with TickerProviderStateMixin {
  late PipelineModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PipelineModel());

    _model.searchTextFieldTextController ??= TextEditingController();
    _model.searchTextFieldFocusNode ??= FocusNode();

    animationsMap.addAll({
      'contactCardOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 50.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 400.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ScaleEffect(
            curve: Curves.easeOut,
            delay: 50.0.ms,
            duration: 400.0.ms,
            begin: Offset(0.3, 0.3),
            end: Offset(1.0, 1.0),
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ContactsRecord>>(
      stream: queryContactsRecord(
        queryBuilder: (contactsRecord) => contactsRecord
            .where(
              'userId',
              isEqualTo: currentUserReference,
            )
            .where(
              'isProcessed',
              isEqualTo: true,
            )
            .where(
              'swipeDirection',
              isNotEqualTo: 'LEFT',
            ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: SpinKitRipple(
                  color: FlutterFlowTheme.of(context).primary,
                  size: 50.0,
                ),
              ),
            ),
          );
        }
        List<ContactsRecord> pipelineContactsRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              automaticallyImplyLeading: false,
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pipeline',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                  ),
                  Text(
                    'Track your active pipeline',
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                        ),
                  ),
                ],
              ),
              actions: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: FlutterFlowIconButton(
                        borderRadius: 20.0,
                        buttonSize: 40.0,
                        fillColor: FlutterFlowTheme.of(context).alternate,
                        icon: Icon(
                          FFIcons.kkrotate,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          var _shouldSetState = false;
                          var confirmDialogResponse = await showDialog<bool>(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Reset Pipeline'),
                                    content: Text(
                                        'Are you sure you want to reset current pipeline to default?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(
                                            alertDialogContext, false),
                                        child: Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.pop(
                                            alertDialogContext, true),
                                        child: Text('Reset'),
                                      ),
                                    ],
                                  );
                                },
                              ) ??
                              false;
                          if (confirmDialogResponse) {
                            _model.apiResulttwx =
                                await BuildshipGroup.rESETALLContactsCall.call(
                              userId: currentUserReference?.id,
                            );

                            _shouldSetState = true;
                            if ((_model.apiResulttwx?.succeeded ?? true)) {
                              await currentUserReference!
                                  .update(createUsersRecordData(
                                recruitsSubmitted: 0,
                                customersSubmitted: 0,
                                recruitsHired: 0,
                                customersWon: 0,
                                contactsReviewed: 0,
                              ));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    BuildshipGroup.rESETALLContactsCall.message(
                                      (_model.apiResulttwx?.jsonBody ?? ''),
                                    )!,
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).secondary,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Error',
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else {
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)).around(SizedBox(width: 8.0)),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(70.0),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 16.0),
                  child: Container(
                    width: double.infinity,
                    child: TextFormField(
                      controller: _model.searchTextFieldTextController,
                      focusNode: _model.searchTextFieldFocusNode,
                      onChanged: (_) => EasyDebounce.debounce(
                        '_model.searchTextFieldTextController',
                        Duration(milliseconds: 250),
                        () async {
                          if (_model.searchTextFieldTextController.text != '') {
                            safeSetState(() {
                              _model.simpleSearchResults = TextSearch(
                                pipelineContactsRecordList
                                    .map(
                                      (record) => TextSearchItem.fromTerms(
                                          record, [
                                        record.name,
                                        record.phone,
                                        record.email,
                                        record.address
                                      ]),
                                    )
                                    .toList(),
                              )
                                  .search(
                                      _model.searchTextFieldTextController.text)
                                  .map((r) => r.object)
                                  .take(5)
                                  .toList();
                              ;
                            });
                            _model.searchResults = _model.simpleSearchResults
                                .toList()
                                .cast<ContactsRecord>();
                            safeSetState(() {});
                          } else {
                            _model.searchResults = [];
                            safeSetState(() {});
                          }
                        },
                      ),
                      autofocus: false,
                      textCapitalization: TextCapitalization.words,
                      obscureText: false,
                      decoration: InputDecoration(
                        isDense: false,
                        labelStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        hintText: 'Search prospects...',
                        hintStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).alternate,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).primary,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        filled: true,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        prefixIcon: Icon(
                          Icons.search_sharp,
                        ),
                        suffixIcon: _model
                                .searchTextFieldTextController!.text.isNotEmpty
                            ? InkWell(
                                onTap: () async {
                                  _model.searchTextFieldTextController?.clear();
                                  if (_model.searchTextFieldTextController
                                              .text !=
                                          '') {
                                    safeSetState(() {
                                      _model.simpleSearchResults = TextSearch(
                                        pipelineContactsRecordList
                                            .map(
                                              (record) =>
                                                  TextSearchItem.fromTerms(
                                                      record, [
                                                record.name,
                                                record.phone,
                                                record.email,
                                                record.address
                                              ]),
                                            )
                                            .toList(),
                                      )
                                          .search(_model
                                              .searchTextFieldTextController
                                              .text)
                                          .map((r) => r.object)
                                          .take(5)
                                          .toList();
                                      ;
                                    });
                                    _model.searchResults = _model
                                        .simpleSearchResults
                                        .toList()
                                        .cast<ContactsRecord>();
                                    safeSetState(() {});
                                  } else {
                                    _model.searchResults = [];
                                    safeSetState(() {});
                                  }

                                  safeSetState(() {});
                                },
                                child: Icon(
                                  Icons.clear,
                                  size: 22,
                                ),
                              )
                            : null,
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      cursorColor: FlutterFlowTheme.of(context).primaryText,
                      enableInteractiveSelection: true,
                      validator: _model.searchTextFieldTextControllerValidator
                          .asValidator(context),
                      inputFormatters: [
                        if (!isAndroid && !isiOS)
                          TextInputFormatter.withFunction((oldValue, newValue) {
                            return TextEditingValue(
                              selection: newValue.selection,
                              text: newValue.text
                                  .toCapitalization(TextCapitalization.words),
                            );
                          }),
                      ],
                    ),
                  ),
                ),
              ),
              centerTitle: false,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 1.0, 0.0),
                child: Builder(
                  builder: (context) {
                    final prospects = _model.searchResults.isNotEmpty
                        ? _model.searchResults
                        : pipelineContactsRecordList
                            .sortedList(
                                keyOf: (e) => e.processedAt!, desc: true)
                            .toList();

                    return ListView.separated(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: prospects.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16.0),
                      itemBuilder: (context, prospectsIndex) {
                        final prospectsItem = prospects[prospectsIndex];
                        return wrapWithModel(
                          model: _model.contactCardModels.getModel(
                            prospectsItem.reference.id,
                            prospectsIndex,
                          ),
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: ContactCardWidget(
                            key: Key(
                              'Keyn4h_${prospectsItem.reference.id}',
                            ),
                            contact: prospectsItem,
                          ),
                        ).animateOnPageLoad(
                            animationsMap['contactCardOnPageLoadAnimation']!);
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
