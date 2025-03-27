const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

/**
 * Function to get the last day of the current month.
 * It sets the time to 23:59:59 to indicate the end of the month.
 * @return {admin.firestore.Timestamp} Firestore Timestamp for end of the month.
 */
function getEndOfMonthTimestamp() {
  const now = new Date();
  const lastDay = new Date(now.getFullYear(), now.getMonth() + 1, 0); // Last day of current month
  lastDay.setHours(23, 59, 59, 999); // Set to end of the day
  return admin.firestore.Timestamp.fromDate(lastDay);
}

/**
 * Cloud Function to add a monthly contribution (debit) for all users.
 * Runs every 5 minutes for testing purposes.
 * @return {Promise<string>} Returns "done" after execution.
 */
exports.addMonthlyContribution = functions.pubsub
  .schedule("every 5 minutes")
  .timeZone("Africa/Nairobi")
  .onRun(async (context) => {
    console.log("Running monthly ledger debit function...");

    try {
      // Get all users
      const usersSnapshot = await db.collection("users").get();
      if (usersSnapshot.empty) {
        console.log("No users found.");
        return null;
      }

      const batch = db.batch();
      const now = admin.firestore.Timestamp.now();
      const deadlineDate = getEndOfMonthTimestamp(); // Last day of the month

      usersSnapshot.forEach((userDoc) => {
        const userData = userDoc.data();
        if (!userData.email) {
          console.warn(`Skipping user ${userDoc.id} (No email found)`);
          return;
        }

        const userEmail = userData.email;
        const userContributionRef = db
          .collection("Contributions")
          .doc(userEmail) // Use user email as document ID
          .collection("Transactions")
          .doc(); // Unique transaction entry

        batch.set(userContributionRef, {
          type: "debit",
          amount: 1000.0,
          date: now,
          status: "Pending",
          deadLineDate: deadlineDate,
          description: "Monthly contribution deducted",
        });
      });

      await batch.commit();
      console.log("Monthly contributions (debits) added successfully.");
    } catch (error) {
      console.error("Error adding contributions:", error);
    }

    return "done";
  });
