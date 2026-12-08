import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_core/firebase_core.dart';

/// Arabic message for any error shown to staff.
String errorMessage(Object error) {
  if (error is FirebaseFunctionsException) {
    // Our callables return Arabic messages already.
    return error.message?.isNotEmpty == true ? error.message! : CommonStrings.genericError;
  }
  if (error is FirebaseException && error.code == 'permission-denied') {
    return CommonStrings.noPermission;
  }
  return CommonStrings.genericError;
}
