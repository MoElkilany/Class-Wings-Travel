import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Offer validity', () {
    final offer = Offer(titleAr: 'عرض', published: true, validUntil: DateTime(2027, 3, 10));

    test('runs through the end of validUntil', () {
      expect(offer.isExpired(DateTime(2027, 3, 10, 23, 59)), isFalse);
      expect(offer.isExpired(DateTime(2027, 3, 11)), isTrue);
    });

    test('no date never expires', () {
      expect(const Offer(titleAr: 'x').isExpired(DateTime(2100)), isFalse);
    });

    test('live = published and not expired', () {
      expect(offer.isLive(DateTime(2027, 3, 1)), isTrue);
      expect(offer.copyWith(published: false).isLive(DateTime(2027, 3, 1)), isFalse);
      expect(offer.isLive(DateTime(2027, 4, 1)), isFalse);
    });
  });

  test('guides sort by order, then title', () {
    final list = [
      const Guide(titleAr: 'ب', contentType: GuideContentType.pdf, order: 2),
      const Guide(titleAr: 'ج', contentType: GuideContentType.pdf, order: 1),
      const Guide(titleAr: 'أ', contentType: GuideContentType.pdf, order: 2),
    ]..sort(ContentHelpers.compareGuides);
    expect(list.map((g) => g.titleAr), ['ج', 'أ', 'ب']);
  });

  test('next guide file index skips used numbers and the cover', () {
    expect(ContentHelpers.nextGuideFileIndex([]), 1);
    expect(
      ContentHelpers.nextGuideFileIndex(['guides/g/1.jpg', 'guides/g/4.png', 'guides/g/cover.jpg']),
      5,
    );
  });

  test('guide content flags', () {
    const g = Guide(titleAr: 'x', contentType: GuideContentType.pdf);
    expect(g.hasContent, isFalse);
    expect(g.isPdf, isTrue);
    expect(g.copyWith(files: ['guides/g/1.pdf']).hasContent, isTrue);
  });

  test('dialable numbers', () {
    expect(PhoneNumbers.dialable('997'), '997');
    expect(PhoneNumbers.dialable('+966 12 660 5000'), '+966126605000');
    expect(PhoneNumbers.dialable('00966126605000'), '+966126605000');
    expect(PhoneNumbers.dialable('٩٩٧'), '997');
    expect(PhoneNumbers.dialable('12'), isNull);
    expect(PhoneNumbers.dialable('call me'), isNull);
  });

  test('JSON written by the dashboard matches the rules (validGuide/validOffer/validSettings)', () {
    final offer = const Offer(titleAr: 'عرض').toJson();
    expect(offer.containsKey('imagePath'), isFalse); // removed fields go away
    expect(offer.containsKey('validUntil'), isFalse);
    expect(offer['order'], isA<int>());
    expect(offer['published'], isFalse);
    final guide = const Guide(titleAr: 'x', contentType: GuideContentType.images).toJson();
    expect(guide['contentType'], 'images');
    expect(guide['files'], isA<List<Object?>>());
    final settings = const AppSettings(certificateTemplate: CertificateTemplate(titleAr: 't')).toJson();
    expect(settings['certificateTemplate'], isA<Map<String, Object?>>());
  });
}
