import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/submitted_reward_tier_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'rewards_widget.dart' show RewardsWidget;
import 'package:flutter/material.dart';

class RewardsModel extends FlutterFlowModel<RewardsWidget> {
  ///  Local state fields for this page.

  RewardStatsStruct? stats;
  void updateStatsStruct(Function(RewardStatsStruct) updateFn) {
    updateFn(stats ??= RewardStatsStruct());
  }

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getRewardStats] action in Rewards widget.
  RewardStatsStruct? rewardStats;
  // Models for submitted_reward_tier dynamic component.
  late FlutterFlowDynamicModels<SubmittedRewardTierModel>
      submittedRewardTierModels1;
  // Models for submitted_reward_tier dynamic component.
  late FlutterFlowDynamicModels<SubmittedRewardTierModel>
      submittedRewardTierModels2;

  @override
  void initState(BuildContext context) {
    submittedRewardTierModels1 =
        FlutterFlowDynamicModels(() => SubmittedRewardTierModel());
    submittedRewardTierModels2 =
        FlutterFlowDynamicModels(() => SubmittedRewardTierModel());
  }

  @override
  void dispose() {
    submittedRewardTierModels1.dispose();
    submittedRewardTierModels2.dispose();
  }
}
