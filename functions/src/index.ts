import { initializeApp } from "firebase-admin/app";
import { setGlobalOptions } from "firebase-functions/v2";

// One region for every function (see CLAUDE.md). Apps call
// FirebaseFunctions.instanceFor(region: 'europe-west1').
setGlobalOptions({ region: "europe-west1", maxInstances: 10 });

initializeApp();

export { createStaffUser, setStaffActive } from "./staff/index.js";
export { issueAccessCode, revokeAccessCode } from "./access/index.js";
export { loginWithAccessCode } from "./access/login.js";
export { onBookingWrite, onPaymentWrite } from "./payments/index.js";
export { onDocumentWrite } from "./push/index.js";
export { broadcastToTrip, closeGathering, onGatheringCreate, onMilestoneCreate } from "./activity/index.js";
export { getFamilyTimeline, onTripCompleted } from "./family/index.js";
