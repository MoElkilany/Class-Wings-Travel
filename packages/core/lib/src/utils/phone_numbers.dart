/// Country of a phone number entered without a `+` prefix.
enum PhoneCountry { egypt, saudi }

/// Normalizes phone numbers to E.164 (`+20…`, `+966…`) — the one shared
/// helper (IMPLEMENTATION_PLAN.md section 4). Functions mirror this logic.
abstract final class PhoneNumbers {
  static final _egypt = RegExp(r'^\+201[0125]\d{8}$');
  static final _saudi = RegExp(r'^\+9665\d{8}$');

  /// Returns the E.164 form, or null when the input is not a valid
  /// Egyptian/Saudi mobile number.
  static String? normalize(String input, {PhoneCountry country = PhoneCountry.egypt}) {
    var s = input.replaceAll(RegExp(r'[\s\-()]'), '');
    s = _toLatinDigits(s);
    if (s.startsWith('00')) s = '+${s.substring(2)}';
    if (!s.startsWith('+')) {
      if (s.startsWith('0')) s = s.substring(1);
      s = switch (country) {
        PhoneCountry.egypt => '+20$s',
        PhoneCountry.saudi => '+966$s',
      };
    }
    return isValid(s) ? s : null;
  }

  static bool isValid(String e164) => _egypt.hasMatch(e164) || _saudi.hasMatch(e164);

  static bool isEgyptian(String e164) => _egypt.hasMatch(e164);
  static bool isSaudi(String e164) => _saudi.hasMatch(e164);

  /// Any dialable number (landline, short code like 997, or E.164): spaces,
  /// dashes and brackets removed, Arabic digits made Latin, `00` → `+`.
  /// Returns null unless it is 3–15 digits with an optional leading `+`.
  static String? dialable(String input) {
    var s = _toLatinDigits(input.replaceAll(RegExp(r'[\s\-()]'), ''));
    if (s.startsWith('00')) s = '+${s.substring(2)}';
    return RegExp(r'^\+?\d{3,15}$').hasMatch(s) ? s : null;
  }

  /// Digits for wa.me links (no `+`).
  static String whatsappDigits(String e164) => e164.replaceFirst('+', '');

  /// Arabic-Indic (٠-٩) and Persian digits typed on Arabic keyboards.
  static String _toLatinDigits(String s) {
    final b = StringBuffer();
    for (final r in s.runes) {
      if (r >= 0x0660 && r <= 0x0669) {
        b.writeCharCode(0x30 + r - 0x0660);
      } else if (r >= 0x06F0 && r <= 0x06F9) {
        b.writeCharCode(0x30 + r - 0x06F0);
      } else {
        b.writeCharCode(r);
      }
    }
    return b.toString();
  }
}
