import { initializeApp } from "firebase-admin/app";
import { setGlobalOptions } from "firebase-functions/v2";

// One region for every function (see CLAUDE.md). Apps call
// FirebaseFunctions.instanceFor(region: 'europe-west1').
setGlobalOptions({ region: "europe-west1", maxInstances: 10 });

initializeApp();

// Functions are added from M1 onwards (see IMPLEMENTATION_PLAN.md, section 4).
