import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Egyptian numbers normalize to +20', () {
    expect(PhoneNumbers.normalize('01012345678'), '+201012345678');
    expect(PhoneNumbers.normalize('010 1234 5678'), '+201012345678');
    expect(PhoneNumbers.normalize('00201012345678'), '+201012345678');
    expect(PhoneNumbers.normalize('+201512345678'), '+201512345678');
    expect(PhoneNumbers.normalize('٠١٠١٢٣٤٥٦٧٨'), '+201012345678');
  });

  test('Saudi numbers normalize to +966', () {
    expect(PhoneNumbers.normalize('0501234567', country: PhoneCountry.saudi), '+966501234567');
    expect(PhoneNumbers.normalize('501234567', country: PhoneCountry.saudi), '+966501234567');
    expect(PhoneNumbers.normalize('+966501234567'), '+966501234567');
  });

  test('invalid numbers return null', () {
    expect(PhoneNumbers.normalize('0101234'), isNull);
    expect(PhoneNumbers.normalize('01312345678'), isNull);
    expect(PhoneNumbers.normalize('hello'), isNull);
    expect(PhoneNumbers.normalize('0501234567'), isNull); // Saudi digits read as Egypt
  });

  test('whatsapp digits drop the plus', () {
    expect(PhoneNumbers.whatsappDigits('+201012345678'), '201012345678');
  });
}
