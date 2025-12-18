const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.setDefaultIsArchivedOnRewardTier = functions.firestore
  .document("company_reward_tiers/{tierId}")
  .onCreate(async (snapshot, context) => {
    try {
      const data = snapshot.data();

      // Check if isArchived field exists
      if (data.isArchived === undefined || data.isArchived === null) {
        console.log(
          `Setting default isArchived=false for reward tier: ${context.params.tierId}`,
        );

        // Update the document with isArchived = false
        await snapshot.ref.update({
          isArchived: false,
        });

        console.log(
          `Successfully set isArchived=false for tier: ${context.params.tierId}`,
        );
      } else {
        console.log(
          `Reward tier ${context.params.tierId} already has isArchived value: ${data.isArchived}`,
        );
      }

      return null;
    } catch (error) {
      console.error(
        `Error setting default isArchived for tier ${context.params.tierId}:`,
        error,
      );
      return null;
    }
  });
