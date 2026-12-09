import '../models/enums.dart';
import '../models/pilgrim.dart';
import '../strings/app_strings.dart';

/// Which documents a pilgrim must have, shared by the dashboard and the app.
abstract final class DocumentRules {
  /// The visa: uploaded by staff for every pilgrim (PDF only), always listed.
  static const visa = 'visa';

  /// Default required documents for a new pilgrim (staff adjust per pilgrim).
  static const defaultRequired = ['passport', 'photo'];

  /// Upload cap for documents (mirrors storage.rules `docUpload`).
  static const maxBytes = 15 * 1024 * 1024;

  /// Stand-in when `documentTypes/visa` doesn't exist.
  static const visaType = DocumentType(key: visa, nameAr: DocumentStrings.visa, acceptsImage: false, order: 999);

  /// The pilgrim's required types in the configured order, then the visa.
  /// Unknown keys still show (named by their key) so nothing is hidden.
  static List<DocumentType> rowsFor(Pilgrim pilgrim, List<DocumentType> types) {
    final byKey = {for (final t in types) t.key: t};
    final required =
        pilgrim.requiredDocumentTypes
            .where((k) => k != visa)
            .map((k) => byKey[k] ?? DocumentType(key: k, nameAr: k))
            .toList()
          ..sort((a, b) => a.order.compareTo(b.order));
    return [...required, byKey[visa] ?? visaType];
  }

  /// A pilgrim may upload anything but the visa, unless it is accepted.
  static bool pilgrimCanUpload(String typeKey, DocumentStatus status) =>
      typeKey != visa && status != DocumentStatus.accepted;

  /// Required documents (visa excluded) still missing or rejected.
  static int needsAction(Pilgrim pilgrim, Map<String, PilgrimDocument> docs) =>
      pilgrim.requiredDocumentTypes.where((k) => k != visa).where((k) {
        final s = docs[k]?.status ?? DocumentStatus.missing;
        return s == DocumentStatus.missing || s == DocumentStatus.rejected;
      }).length;
}
