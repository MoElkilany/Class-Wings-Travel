import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_test/flutter_test.dart';

final _trip = Trip(
  type: TripType.umrah,
  name: 'عمرة رجب',
  startDate: DateTime(2027, 1, 10),
  endDate: DateTime(2027, 1, 25),
  seats: 40,
  prices: const RoomPrices(quad: 1, triple: 1, double: 1),
  supervisorIds: const TripSupervisors(primary: 's1'),
);

Pilgrim _pilgrim(Gender g, {String en = 'Ahmed El-Sayed'}) => Pilgrim(
      bookingId: 'b1',
      tripId: 't1',
      fullNameAr: 'أحمد السيد',
      fullNameEn: en,
      gender: g,
      birthDate: DateTime(1960),
      passportNumber: 'A1',
      passportExpiry: DateTime(2030),
    );

Milestone _m(MilestoneKey key, DateTime at) => Milestone(key: key, labelAr: 'x', at: at, createdBy: 's1');

void main() {
  test('ready only when the trip is completed', () {
    expect(CertificateRules.isReady(_trip), isFalse);
    expect(CertificateRules.isReady(_trip.copyWith(status: TripStatus.ongoing)), isFalse);
    expect(CertificateRules.isReady(_trip.copyWith(status: TripStatus.completed)), isTrue);
  });

  test('empty template uses the default title and gendered body', () {
    const t = CertificateTemplate();
    expect(CertificateRules.title(t), CertificateStrings.defaultTitle);
    final male = CertificateRules.body(t, _pilgrim(Gender.male), _trip);
    final female = CertificateRules.body(t, _pilgrim(Gender.female), _trip);
    expect(male, contains('أحمد السيد'));
    expect(male, contains('عمرة رجب'));
    expect(male, contains('أتمّ '));
    expect(female, contains('أتمّت'));
    expect(male, isNot(contains('{')));
  });

  test('owner template fills every placeholder', () {
    const t = CertificateTemplate(titleAr: '  شهادة  ', bodyAr: '{name} — {trip} — {name}');
    expect(CertificateRules.title(t), 'شهادة');
    expect(CertificateRules.body(t, _pilgrim(Gender.male), _trip), 'أحمد السيد — عمرة رجب — أحمد السيد');
  });

  test('umrah date is the first umrah_done milestone, else the start date', () {
    expect(CertificateRules.umrahDate(_trip, const []), DateTime(2027, 1, 10));
    expect(
      CertificateRules.umrahDate(_trip, [
        _m(MilestoneKey.airport, DateTime(2027, 1, 10)),
        _m(MilestoneKey.umrahDone, DateTime(2027, 1, 12)),
        _m(MilestoneKey.umrahDone, DateTime(2027, 1, 11)),
      ]),
      DateTime(2027, 1, 11),
    );
  });

  test('file name is a safe slug of the English name', () {
    expect(CertificateRules.fileName(_pilgrim(Gender.male)), 'umrah-certificate-ahmed-el-sayed.png');
    expect(CertificateRules.fileName(_pilgrim(Gender.male, en: ' ')), 'umrah-certificate.png');
  });
}
