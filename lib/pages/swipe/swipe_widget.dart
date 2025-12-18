import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/contacts_empty_state_widget.dart';
import '/components/skeleton_swipe_card_widget.dart';
import '/components/swipe_card_contact_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_swipeable_stack.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/swipe/swipe_contact_disposition/swipe_contact_disposition_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/permissions_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'swipe_model.dart';
export 'swipe_model.dart';

class SwipeWidget extends StatefulWidget {
  const SwipeWidget({super.key});

  static String routeName = 'Swipe';
  static String routePath = '/swipe';

  @override
  State<SwipeWidget> createState() => _SwipeWidgetState();
}

class _SwipeWidgetState extends State<SwipeWidget> {
  late SwipeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SwipeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setDarkModeSetting(context, ThemeMode.dark);
      await actions.lockOrientation();
    });
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      await actions.unlockOrientation();
    }();

    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: true,
          title: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Swipe',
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
                      fontWeight:
                          FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                    ),
              ),
              Text(
                'Build your network',
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.outfit(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 40.0,
                    icon: Icon(
                      Icons.delete_rounded,
                      color: FlutterFlowTheme.of(context).info,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      var _shouldSetState = false;
                      var confirmDialogResponse = await showDialog<bool>(
                            context: context,
                            builder: (alertDialogContext) {
                              return AlertDialog(
                                title: Text('Delete ALL Contacts'),
                                content: Text(
                                    'Are you sure you want to delete all your contacts?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(
                                        alertDialogContext, false),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext, true),
                                    child: Text('Delete'),
                                  ),
                                ],
                              );
                            },
                          ) ??
                          false;
                      if (confirmDialogResponse) {
                        _model.apiResultdg0 =
                            await BuildshipGroup.dELETEAllContactsCall.call(
                          userId: currentUserReference?.id,
                        );

                        _shouldSetState = true;
                        if ((_model.apiResultdg0?.succeeded ?? true)) {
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
                                BuildshipGroup.dELETEAllContactsCall.message(
                                  (_model.apiResultdg0?.jsonBody ?? ''),
                                )!,
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).success,
                            ),
                          );
                        } else {
                          if (_shouldSetState) safeSetState(() {});
                          return;
                        }
                      } else {
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }

                      if (_shouldSetState) safeSetState(() {});
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
                  child: FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 40.0,
                    icon: Icon(
                      FFIcons.kkrefresh,
                      color: FlutterFlowTheme.of(context).info,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      var _shouldSetState = false;
                      HapticFeedback.lightImpact();
                      var confirmDialogResponse = await showDialog<bool>(
                            context: context,
                            builder: (alertDialogContext) {
                              return AlertDialog(
                                title: Text('Sync Contacts'),
                                content: Text(
                                    'Tapping this will sync your current contacts and update any changes.'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(
                                        alertDialogContext, false),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext, true),
                                    child: Text('Sync'),
                                  ),
                                ],
                              );
                            },
                          ) ??
                          false;
                      if (confirmDialogResponse) {
                        await requestPermission(contactsPermission);
                        _model.importContacts = await actions.importContacts();
                        _shouldSetState = true;
                        if (_model.importContacts!.success) {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Imported: ${_model.importContacts?.imported.toString()} • Updated: ${_model.importContacts?.updated.toString()}',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).success,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _model.importContacts!.error,
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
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
              ],
            ),
          ],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                    child: FutureBuilder<List<ContactsRecord>>(
                      future: queryContactsRecordOnce(
                        queryBuilder: (contactsRecord) => contactsRecord
                            .where(
                              'isProcessed',
                              isNotEqualTo: true,
                            )
                            .where(
                              'userId',
                              isEqualTo: currentUserReference,
                            ),
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return SkeletonSwipeCardWidget();
                        }
                        List<ContactsRecord> swipeableStackContactsRecordList =
                            snapshot.data!;
                        if (swipeableStackContactsRecordList.isEmpty) {
                          return Center(
                            child: ContactsEmptyStateWidget(),
                          );
                        }

                        return FlutterFlowSwipeableStack(
                          onSwipeFn: (index) {},
                          onLeftSwipe: (index) async {
                            final swipeableStackContactsRecord =
                                swipeableStackContactsRecordList[index];
                            HapticFeedback.selectionClick();

                            await swipeableStackContactsRecord.reference
                                .update({
                              ...createContactsRecordData(
                                isProcessed: true,
                                swipeDirection: 'LEFT',
                                swipeResult: 'PASS',
                              ),
                              ...mapToFirestore(
                                {
                                  'processedAt': FieldValue.serverTimestamp(),
                                },
                              ),
                            });

                            await currentUserReference!.update({
                              ...mapToFirestore(
                                {
                                  'contacts_reviewed': FieldValue.increment(1),
                                },
                              ),
                            });
                          },
                          onRightSwipe: (index) async {
                            final swipeableStackContactsRecord =
                                swipeableStackContactsRecordList[index];
                            HapticFeedback.lightImpact();
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              isDismissible: false,
                              enableDrag: false,
                              useSafeArea: true,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: SwipeContactDispositionWidget(
                                      contact: swipeableStackContactsRecord,
                                      isSuper: false,
                                      selectAction: (selection, isSuper) async {
                                        await swipeableStackContactsRecord
                                            .reference
                                            .update({
                                          ...createContactsRecordData(
                                            prospectType: selection,
                                            isProcessed: true,
                                            swipeDirection: 'RIGHT',
                                            swipeResult: 'YES',
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'processedAt':
                                                  FieldValue.serverTimestamp(),
                                            },
                                          ),
                                        });
                                        if (selection == 'Customer') {
                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'customers_submitted':
                                                    FieldValue.increment(1),
                                                'contacts_reviewed':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'recruits_submitted':
                                                    FieldValue.increment(1),
                                                'contacts_reviewed':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }

                                        await BuildshipGroup.onSwipeActionCall
                                            .call(
                                          userId: currentUserReference?.id,
                                          contactId:
                                              swipeableStackContactsRecord
                                                  .reference.id,
                                        );

                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context)
                                            .clearSnackBars();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '${selection} added',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 2000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .success,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          onUpSwipe: (index) async {
                            final swipeableStackContactsRecord =
                                swipeableStackContactsRecordList[index];
                            HapticFeedback.mediumImpact();
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              isDismissible: false,
                              enableDrag: false,
                              useSafeArea: true,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: SwipeContactDispositionWidget(
                                      contact: swipeableStackContactsRecord,
                                      isSuper: true,
                                      selectAction: (selection, isSuper) async {
                                        await swipeableStackContactsRecord
                                            .reference
                                            .update({
                                          ...createContactsRecordData(
                                            prospectType: selection,
                                            isProcessed: true,
                                            swipeDirection: 'UP',
                                            swipeResult: 'SUPER',
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'processedAt':
                                                  FieldValue.serverTimestamp(),
                                            },
                                          ),
                                        });
                                        if (selection == 'Customer') {
                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'customers_submitted':
                                                    FieldValue.increment(1),
                                                'contacts_reviewed':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        } else {
                                          await currentUserReference!.update({
                                            ...mapToFirestore(
                                              {
                                                'recruits_submitted':
                                                    FieldValue.increment(1),
                                                'contacts_reviewed':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });
                                        }

                                        await BuildshipGroup.onSwipeActionCall
                                            .call(
                                          userId: currentUserReference?.id,
                                          contactId:
                                              swipeableStackContactsRecord
                                                  .reference.id,
                                        );

                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context)
                                            .clearSnackBars();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '${selection} added',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 2000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .success,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          onDownSwipe: (index) {},
                          itemBuilder: (context, swipeableStackIndex) {
                            final swipeableStackContactsRecord =
                                swipeableStackContactsRecordList[
                                    swipeableStackIndex];
                            return wrapWithModel(
                              model: _model.swipeCardContactModels.getModel(
                                swipeableStackContactsRecord.reference.id,
                                swipeableStackIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: SwipeCardContactWidget(
                                key: Key(
                                  'Keyzs4_${swipeableStackContactsRecord.reference.id}',
                                ),
                                contact: swipeableStackContactsRecord,
                              ),
                            );
                          },
                          itemCount: swipeableStackContactsRecordList.length,
                          controller: _model.swipeableStackController,
                          loop: false,
                          cardDisplayCount: 3,
                          scale: 0.9,
                          cardPadding: EdgeInsets.all(12.0),
                          backCardOffset: const Offset(3.0, 40.0),
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderColor: Colors.transparent,
                            borderRadius: 30.0,
                            buttonSize: 60.0,
                            fillColor: FlutterFlowTheme.of(context).alternate,
                            icon: Icon(
                              Icons.close_rounded,
                              color: FlutterFlowTheme.of(context).error,
                              size: 32.0,
                            ),
                            onPressed: () async {
                              HapticFeedback.selectionClick();
                              _model.swipeableStackController.swipeLeft();
                            },
                          ),
                          Text(
                            'Pass',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 4.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFEAB407),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 8.0,
                                  color: Color(0x37FFD33A),
                                  offset: Offset(
                                    0.0,
                                    2.0,
                                  ),
                                  spreadRadius: 1.0,
                                )
                              ],
                              shape: BoxShape.circle,
                            ),
                            child: FlutterFlowIconButton(
                              borderColor: Colors.transparent,
                              borderRadius: 35.0,
                              buttonSize: 70.0,
                              fillColor: Color(0xFFEAB407),
                              icon: Icon(
                                FFIcons.kkstarFilled,
                                color: Colors.white,
                                size: 36.0,
                              ),
                              onPressed: () async {
                                HapticFeedback.mediumImpact();
                                _model.swipeableStackController.swipeTop();
                              },
                            ),
                          ),
                          Text(
                            'Super',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 4.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 30.0,
                            buttonSize: 60.0,
                            fillColor: FlutterFlowTheme.of(context).alternate,
                            icon: Icon(
                              Icons.check_rounded,
                              color: FlutterFlowTheme.of(context).success,
                              size: 32.0,
                            ),
                            onPressed: () async {
                              HapticFeedback.lightImpact();
                              _model.swipeableStackController.swipeRight();
                            },
                          ),
                          Text(
                            'Yes',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.outfit(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 4.0)),
                      ),
                    ]
                        .divide(SizedBox(width: 12.0))
                        .around(SizedBox(width: 12.0)),
                  ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        ),
      ),
    );
  }
}
