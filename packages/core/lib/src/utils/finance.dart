import '../models/booking.dart';
import '../models/enums.dart';
import '../models/trip.dart';
import '../models/trip_finance.dart';
import 'booking_helpers.dart';

/// Per-person cost of one room type: flight + hotel + visa + meals.
extension TripCostsX on TripCosts {
  int variablePerPerson(RoomType room) =>
      flightPerPerson + hotelPerPerson.forRoom(room) + visaPerPerson + mealsPerPerson;

  /// Costs paid once for the whole group (split over the people).
  int get sharedTotal =>
      transportTotal + supervisorTotal + other.fold(0, (sum, o) => sum + o.amount);
}

extension HotelCostsX on HotelCosts {
  int forRoom(RoomType room) => switch (room) {
        RoomType.quad => quad,
        RoomType.triple => triple,
        RoomType.double => this.double,
      };
}

/// One row of the profit table (a room type).
class RoomProfit {
  const RoomProfit({
    required this.room,
    required this.people,
    required this.price,
    required this.costPerPerson,
    required this.revenue,
    required this.cost,
  });

  final RoomType room;
  final int people;

  /// List selling price per person (trip.prices).
  final int price;

  /// Variable cost + this person's share of the group costs.
  final int costPerPerson;

  /// Sum of booking totals (after discounts) for this room type.
  final int revenue;

  /// Cost of the people sold in this room type.
  final int cost;

  /// Planned profit per person at the list price.
  int get profitPerPerson => price - costPerPerson;
  int get profit => revenue - cost;
}

/// Trip profit computed from costs + active bookings. All money is int EGP;
/// totals are exact, only the per-person split of group costs is rounded.
class TripProfit {
  TripProfit._({
    required this.rooms,
    required this.revenue,
    required this.collected,
    required this.outstanding,
    required this.totalCost,
    required this.people,
    required this.sharedPerPerson,
  });

  factory TripProfit.compute({
    required Trip trip,
    required TripCosts costs,
    required List<Booking> bookings,
  }) {
    final active = bookings.where((b) => b.status == BookingStatus.active).toList();
    final peopleBy = {for (final r in RoomType.values) r: 0};
    final revenueBy = {for (final r in RoomType.values) r: 0};
    var collected = 0;
    var outstanding = 0;
    for (final b in active) {
      peopleBy[b.roomType] = peopleBy[b.roomType]! + b.pilgrimIds.length;
      revenueBy[b.roomType] = revenueBy[b.roomType]! + b.total;
      collected += b.paid;
      if (b.remainingAmount > 0) outstanding += b.remainingAmount;
    }
    final people = peopleBy.values.fold(0, (a, b) => a + b);
    final shared = costs.sharedTotal;
    // Before anyone books, split group costs over the seats (a projection).
    final shareBase = people > 0 ? people : trip.seats;
    final sharedPerPerson = shareBase > 0 ? (shared / shareBase).round() : shared;

    final rooms = [
      for (final r in RoomType.values)
        RoomProfit(
          room: r,
          people: peopleBy[r]!,
          price: trip.prices.forRoom(r),
          costPerPerson: costs.variablePerPerson(r) + sharedPerPerson,
          revenue: revenueBy[r]!,
          cost: costs.variablePerPerson(r) * peopleBy[r]! +
              (people > 0 ? (shared * peopleBy[r]! / people).round() : 0),
        ),
    ];
    final variableCost = RoomType.values
        .fold(0, (sum, r) => sum + costs.variablePerPerson(r) * peopleBy[r]!);
    return TripProfit._(
      rooms: rooms,
      revenue: revenueBy.values.fold(0, (a, b) => a + b),
      collected: collected,
      outstanding: outstanding,
      // Group costs are spent even with few bookings.
      totalCost: variableCost + shared,
      people: people,
      sharedPerPerson: sharedPerPerson,
    );
  }

  final List<RoomProfit> rooms;
  final int revenue;
  final int collected;
  final int outstanding;
  final int totalCost;
  final int people;
  final int sharedPerPerson;

  int get profit => revenue - totalCost;

  /// Average profit per person sold (null before any booking).
  int? get profitPerPerson => people == 0 ? null : (profit / people).round();
}
