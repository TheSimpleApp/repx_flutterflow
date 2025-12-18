const admin = require("firebase-admin/app");
admin.initializeApp();

const setDefaultIsArchivedOnRewardTier = require("./set_default_is_archived_on_reward_tier.js");
exports.setDefaultIsArchivedOnRewardTier =
  setDefaultIsArchivedOnRewardTier.setDefaultIsArchivedOnRewardTier;
