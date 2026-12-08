import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('passport must be valid 6 months after the trip ends', () {
    final tripEnd = DateTime(2027, 1, 25);
    expect(PassportRules.expiresTooSoon(DateTime(2027, 7, 24), tripEnd), isTrue);
    expect(PassportRules.expiresTooSoon(DateTime(2027, 7, 25), tripEnd), isFalse);
    expect(PassportRules.expiresTooSoon(DateTime(2030, 1, 1), tripEnd), isFalse);
    // Month overflow (Aug + 6 = Feb of next year).
    expect(PassportRules.expiresTooSoon(DateTime(2028, 2, 1), DateTime(2027, 8, 31)), isTrue);
  });

  test('price per room type', () {
    const p = RoomPrices(quad: 1, triple: 2, double: 3);
    expect(p.forRoom(RoomType.quad), 1);
    expect(p.forRoom(RoomType.triple), 2);
    expect(p.forRoom(RoomType.double), 3);
  });

  test('random tokens are long, url-safe and different', () {
    final a = RandomTokens.generate();
    expect(a.length, 24);
    expect(RegExp(r'^[A-Za-z0-9]+$').hasMatch(a), isTrue);
    expect(RandomTokens.generate(), isNot(a));
  });

  test('access code status round-trips and builds its doc id', () {
    final s = AccessCodeStatus.fromJson({
      'id': 'booking_b1',
      'subjectType': 'booking',
      'subjectId': 'b1',
      'phone': '+201011111111',
      'revoked': true,
    });
    expect(s.subjectType, AccessSubjectType.booking);
    expect(s.revoked, isTrue);
    expect(AccessCodeStatus.docId(AccessSubjectType.supervisor, 's1'), 'supervisor_s1');
  });

  test('WhatsApp link carries the phone digits and the encoded message', () {
    final uri = AppLinks.whatsapp('+201011111111', 'كود: AB 23');
    expect(uri.toString(), startsWith('https://wa.me/201011111111?text='));
    expect(uri.queryParameters['text'], 'كود: AB 23');
  });
}
