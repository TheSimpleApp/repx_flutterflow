import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/new_reward_tier_bottom_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'submitted_reward_tier_model.dart';
export 'submitted_reward_tier_model.dart';

class SubmittedRewardTierWidget extends StatefulWidget {
  const SubmittedRewardTierWidget({
    super.key,
    required this.reward,
  });

  final CompanyRewardTiersRecord? reward;

  @override
  State<SubmittedRewardTierWidget> createState() =>
      _SubmittedRewardTierWidgetState();
}

class _SubmittedRewardTierWidgetState extends State<SubmittedRewardTierWidget> {
  late SubmittedRewardTierModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubmittedRewardTierModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthUserStreamWidget(
      builder: (context) => InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          HapticFeedback.lightImpact();
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            isDismissible: false,
            enableDrag: false,
            useSafeArea: true,
            context: context,
            builder: (context) {
              return Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: NewRewardTierBottomWidget(
                  enableImage: false,
                  rewardType: widget.reward!.type!,
                  isEdit: true,
                  currentReward: widget.reward,
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        },
        onLongPress: () async {
          HapticFeedback.heavyImpact();
          var confirmDialogResponse = await showDialog<bool>(
                context: context,
                builder: (alertDialogContext) {
                  return AlertDialog(
                    title: Text('Delete Reward'),
                    content: Text(
                        'Are you sure you want to delete this reward? This action cannot be undone.'),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(alertDialogContext, false),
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
            await widget.reward!.reference.delete();
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Reward deleted',
                  style: TextStyle(
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                ),
                duration: Duration(milliseconds: 4000),
                backgroundColor: FlutterFlowTheme.of(context).secondary,
              ),
            );
          } else {
            return;
          }
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  () {
                    if ((valueOrDefault(
                                currentUserDocument?.recruitsSubmitted, 0) >=
                            widget.reward!.amount) &&
                        (widget.reward?.type == RewardTierType.SUBMISSION)) {
                      return Color(0xFF152734);
                    } else if ((valueOrDefault(
                                currentUserDocument?.recruitsHired, 0) >=
                            widget.reward!.amount) &&
                        (widget.reward?.type == RewardTierType.HIRE)) {
                      return Color(0xFF172C1F);
                    } else {
                      return FlutterFlowTheme.of(context).secondaryBackground;
                    }
                  }(),
                  Color(0xFF152734),
                ),
                valueOrDefault<Color>(
                  () {
                    if ((valueOrDefault(
                                currentUserDocument?.recruitsSubmitted, 0) >=
                            widget.reward!.amount) &&
                        (widget.reward?.type == RewardTierType.SUBMISSION)) {
                      return Color(0xFF0F1418);
                    } else if ((valueOrDefault(
                                currentUserDocument?.recruitsHired, 0) >=
                            widget.reward!.amount) &&
                        (widget.reward?.type == RewardTierType.HIRE)) {
                      return Color(0xFF0E1310);
                    } else {
                      return FlutterFlowTheme.of(context).secondaryBackground;
                    }
                  }(),
                  FlutterFlowTheme.of(context).secondaryBackground,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: FlutterFlowTheme.of(context).alternate,
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Builder(
                      builder: (context) {
                        if (valueOrDefault<bool>(
                          valueOrDefault<bool>(
                                (valueOrDefault(
                                            currentUserDocument
                                                ?.recruitsSubmitted,
                                            0) >=
                                        widget.reward!.amount) &&
                                    (widget.reward?.type ==
                                        RewardTierType.SUBMISSION),
                                false,
                              ) ||
                              valueOrDefault<bool>(
                                (valueOrDefault(
                                            currentUserDocument?.recruitsHired,
                                            0) >=
                                        widget.reward!.amount) &&
                                    (widget.reward?.type ==
                                        RewardTierType.HIRE),
                                false,
                              ),
                          false,
                        )) {
                          return Icon(
                            FFIcons.kklockOpen,
                            color: widget.reward?.type ==
                                    RewardTierType.SUBMISSION
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).success,
                            size: 32.0,
                          );
                        } else {
                          return Icon(
                            FFIcons.kklock,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 32.0,
                          );
                        }
                      },
                    ),
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        valueOrDefault<String>(
                                          widget.reward?.title,
                                          'Premium Polo',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.outfit(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: valueOrDefault(
                                                          currentUserDocument
                                                              ?.recruitsSubmitted,
                                                          0) <
                                                      widget.reward!.amount
                                                  ? FlutterFlowTheme.of(context)
                                                      .secondaryText
                                                  : FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(width: 8.0)),
                                  ),
                                  Text(
                                    valueOrDefault<String>(
                                      widget.reward?.subtitle,
                                      'Official Team Gear',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.outfit(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: valueOrDefault(
                                                      currentUserDocument
                                                          ?.recruitsSubmitted,
                                                      0) <
                                                  widget.reward!.amount
                                              ? FlutterFlowTheme.of(context)
                                                  .secondaryText
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      if (widget.reward?.type ==
                                          RewardTierType.SUBMISSION) {
                                        return Text(
                                          '${(valueOrDefault(currentUserDocument?.recruitsSubmitted, 0) > widget.reward!.amount) && (widget.reward?.type == RewardTierType.SUBMISSION) ? widget.reward?.amount.toString() : valueOrDefault<String>(
                                              valueOrDefault(
                                                      currentUserDocument
                                                          ?.recruitsSubmitted,
                                                      0)
                                                  .toString(),
                                              '0',
                                            )}/${widget.reward?.amount.toString()} submissions',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.outfit(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color: valueOrDefault(
                                                            currentUserDocument
                                                                ?.recruitsSubmitted,
                                                            0) >=
                                                        widget.reward!.amount
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText
                                                    : FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        );
                                      } else {
                                        return Text(
                                          '${valueOrDefault(currentUserDocument?.recruitsHired, 0) > widget.reward!.amount ? widget.reward?.amount.toString() : valueOrDefault(currentUserDocument?.recruitsHired, 0).toString()}/${widget.reward?.amount.toString()} hires',
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                font: GoogleFonts.outfit(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                                color: valueOrDefault(
                                                            currentUserDocument
                                                                ?.recruitsSubmitted,
                                                            0) >=
                                                        widget.reward!.amount
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText
                                                    : FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (valueOrDefault<bool>(
                            valueOrDefault<bool>(
                                  (valueOrDefault(
                                              currentUserDocument
                                                  ?.recruitsSubmitted,
                                              0) >=
                                          widget.reward!.amount) &&
                                      (widget.reward?.type ==
                                          RewardTierType.SUBMISSION),
                                  false,
                                ) ||
                                valueOrDefault<bool>(
                                  (valueOrDefault(
                                              currentUserDocument
                                                  ?.recruitsHired,
                                              0) >=
                                          widget.reward!.amount) &&
                                      (widget.reward?.type ==
                                          RewardTierType.HIRE),
                                  false,
                                ),
                            false,
                          ))
                            Container(
                              decoration: BoxDecoration(
                                color: valueOrDefault<Color>(
                                  widget.reward?.type ==
                                          RewardTierType.SUBMISSION
                                      ? Color(0x1A38ADEF)
                                      : Color(0x193CB371),
                                  FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                borderRadius: BorderRadius.circular(24.0),
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget.reward?.type ==
                                            RewardTierType.SUBMISSION
                                        ? FlutterFlowTheme.of(context).primary
                                        : FlutterFlowTheme.of(context).success,
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.check_rounded,
                                  color: widget.reward?.type ==
                                          RewardTierType.SUBMISSION
                                      ? FlutterFlowTheme.of(context).primary
                                      : FlutterFlowTheme.of(context).success,
                                  size: 24.0,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
