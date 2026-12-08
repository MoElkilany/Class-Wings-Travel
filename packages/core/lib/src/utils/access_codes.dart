/// Access-code format, mirrored from functions/src/access/codes.ts (keep in sync).
abstract final class AccessCodeRules {
  /// No 0/O, 1/I/L — easy to read aloud and type.
  static const alphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  static const length = 6;

  /// Upper case, spaces removed (the server compares the same way).
  static String canonical(String input) =>
      input.replaceAll(RegExp(r'\s'), '').toUpperCase();

  /// True when [input] looks like a code (after [canonical]).
  static bool looksValid(String input) {
    final c = canonical(input);
    return c.length == length && c.split('').every(alphabet.contains);
  }
}
