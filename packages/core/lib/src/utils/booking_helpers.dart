import 'dart:math';

import '../models/enums.dart';
import '../models/trip.dart';

extension RoomPricesX on RoomPrices {
  /// Selling price per person for [room], EGP.
  int forRoom(RoomType room) => switch (room) {
        RoomType.quad => quad,
        RoomType.triple => triple,
        RoomType.double => this.double,
      };
}

abstract final class PassportRules {
  /// Saudi visas need a passport valid at least 6 months after the trip.
  static const monthsAfterTrip = 6;

  /// True when [expiry] is less than 6 months after [tripEnd].
  static bool expiresTooSoon(DateTime expiry, DateTime tripEnd) {
    final limit = DateTime(tripEnd.year, tripEnd.month + monthsAfterTrip, tripEnd.day);
    return expiry.isBefore(limit);
  }
}

abstract final class RandomTokens {
  static const _alphabet = 'abcdefghijkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// URL-safe random token (family page links).
  static String generate([int length = 24]) {
    final r = Random.secure();
    return List.generate(length, (_) => _alphabet[r.nextInt(_alphabet.length)]).join();
  }
}

/// Public links shared with customers.
abstract final class AppLinks {
  /// Download page for the mobile app. Placeholder on Firebase Hosting until
  /// the store listings exist (M10 points it at a store-redirect page).
  static const appDownload = 'https://class-wings-travel.web.app/app';

  /// Privacy policy (store listings and in-app link), on the family site.
  static const privacyPolicy = 'https://class-wings-family.web.app/privacy';

  /// Family page (Hosting target `family`, built in M9): milestones only.
  static String familyPage(String familyToken) => 'https://class-wings-family.web.app/$familyToken';

  /// wa.me link that opens a chat with [e164] and a prefilled [text].
  static Uri whatsapp(String e164, String text) => Uri.parse(
        'https://wa.me/${e164.replaceFirst('+', '')}?text=${Uri.encodeComponent(text)}',
      );
}
