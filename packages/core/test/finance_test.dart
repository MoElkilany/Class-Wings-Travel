import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_test/flutter_test.dart';

Trip _trip({int seats = 40}) => Trip(
      type: TripType.umrah,
      name: 'عمرة',
      startDate: DateTime(2027, 1, 10),
      endDate: DateTime(2027, 1, 25),
      seats: seats,
      prices: const RoomPrices(quad: 50000, triple: 55000, double: 60000),
      supervisorIds: const TripSupervisors(primary: 's1'),
    );

Booking _booking(RoomType room, int people, int total, {int paid = 0, BookingStatus status = BookingStatus.active}) =>
    Booking(
      tripId: 't1',
      roomType: room,
      payerName: 'x',
      payerPhone: '+201000000000',
      pilgrimIds: List.generate(people, (i) => 'p$i'),
      total: total,
      paid: paid,
      remaining: total - paid,
      familyToken: 'f',
      status: status,
    );

const _costs = TripCosts(
  flightPerPerson: 15000,
  hotelPerPerson: HotelCosts(quad: 10000, triple: 12000, double: 16000),
  visaPerPerson: 5000,
  mealsPerPerson: 2000,
  transportTotal: 20000,
  supervisorTotal: 10000,
  other: [OtherCost(label: 'هدايا', amount: 2000)],
);

void main() {
  test('variable and shared costs', () {
    expect(_costs.variablePerPerson(RoomType.quad), 32000);
    expect(_costs.variablePerPerson(RoomType.double), 38000);
    expect(_costs.sharedTotal, 32000);
  });

  test('profit per trip, per room type and per person', () {
    final p = TripProfit.compute(
      trip: _trip(),
      costs: _costs,
      bookings: [
        _booking(RoomType.quad, 4, 200000, paid: 200000),
        _booking(RoomType.quad, 2, 95000, paid: 50000), // discounted
        _booking(RoomType.double, 2, 120000),
        _booking(RoomType.triple, 3, 165000, status: BookingStatus.cancelled),
      ],
    );
    expect(p.people, 8);
    expect(p.revenue, 415000);
    expect(p.collected, 250000);
    expect(p.outstanding, 165000);
    // 6 × 32000 + 2 × 38000 + 32000 shared.
    expect(p.totalCost, 300000);
    expect(p.profit, 115000);
    expect(p.profitPerPerson, 14375);
    expect(p.sharedPerPerson, 4000);

    final quad = p.rooms.firstWhere((r) => r.room == RoomType.quad);
    expect(quad.people, 6);
    expect(quad.costPerPerson, 36000);
    expect(quad.profitPerPerson, 14000); // 50000 list − 36000
    expect(quad.revenue, 295000);
    expect(quad.cost, 216000); // 6 × 32000 + 6/8 of 32000
    expect(quad.profit, 79000);
    final triple = p.rooms.firstWhere((r) => r.room == RoomType.triple);
    expect(triple.people, 0);
    expect(triple.revenue, 0);
  });

  test('before any booking: group costs split over the seats, totals still count them', () {
    final p = TripProfit.compute(trip: _trip(seats: 40), costs: _costs, bookings: const []);
    expect(p.people, 0);
    expect(p.sharedPerPerson, 800);
    expect(p.totalCost, 32000);
    expect(p.profit, -32000);
    expect(p.profitPerPerson, isNull);
    expect(p.rooms.first.costPerPerson, 32800);
  });

  test('empty costs mean zero cost', () {
    final p = TripProfit.compute(trip: _trip(), costs: const TripCosts(), bookings: [_booking(RoomType.double, 1, 60000)]);
    expect(p.totalCost, 0);
    expect(p.profit, 60000);
  });
}
