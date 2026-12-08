import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';

/// Editable copies of the trip's list items. Each owns its controllers.

class FlightDraft {
  FlightDraft([Flight? f])
      : direction = f?.direction ?? FlightDirection.outbound,
        airline = TextEditingController(text: f?.airline),
        number = TextEditingController(text: f?.flightNumber),
        from = TextEditingController(text: f?.fromAirport),
        to = TextEditingController(text: f?.toAirport),
        terminal = TextEditingController(text: f?.terminal),
        departAt = f?.departAt,
        arriveAt = f?.arriveAt;

  FlightDirection direction;
  final TextEditingController airline, number, from, to, terminal;
  DateTime? departAt, arriveAt;

  bool get datesSet => departAt != null && arriveAt != null;

  Flight toModel() => Flight(
        direction: direction,
        airline: airline.text.trim(),
        flightNumber: number.text.trim(),
        fromAirport: from.text.trim().toUpperCase(),
        toAirport: to.text.trim().toUpperCase(),
        terminal: terminal.text.trim().isEmpty ? null : terminal.text.trim(),
        departAt: departAt!,
        arriveAt: arriveAt!,
      );

  void dispose() {
    for (final c in [airline, number, from, to, terminal]) {
      c.dispose();
    }
  }
}

class HotelDraft {
  HotelDraft([Hotel? h])
      : city = h?.city ?? HolyCity.makkah,
        name = TextEditingController(text: h?.name),
        address = TextEditingController(text: h?.addressAr),
        lat = TextEditingController(text: h?.lat.toString()),
        lng = TextEditingController(text: h?.lng.toString()),
        mapsUrl = TextEditingController(text: h?.mapsUrl),
        checkIn = h?.checkIn,
        checkOut = h?.checkOut;

  HolyCity city;
  final TextEditingController name, address, lat, lng, mapsUrl;
  DateTime? checkIn, checkOut;

  bool get datesSet => checkIn != null && checkOut != null;

  double? get latValue => double.tryParse(lat.text.trim());
  double? get lngValue => double.tryParse(lng.text.trim());

  Uri? get previewUri {
    final la = latValue, ln = lngValue;
    if (la == null || ln == null) return null;
    return Uri.parse('https://www.google.com/maps/search/?api=1&query=$la,$ln');
  }

  Hotel toModel() => Hotel(
        city: city,
        name: name.text.trim(),
        addressAr: address.text.trim(),
        lat: latValue!,
        lng: lngValue!,
        checkIn: checkIn!,
        checkOut: checkOut!,
        mapsUrl: mapsUrl.text.trim().isEmpty ? null : mapsUrl.text.trim(),
      );

  void dispose() {
    for (final c in [name, address, lat, lng, mapsUrl]) {
      c.dispose();
    }
  }
}

class DayDraft {
  DayDraft([ProgramDay? d])
      : title = TextEditingController(text: d?.title),
        details = TextEditingController(text: d?.details),
        date = d?.date;

  final TextEditingController title, details;
  DateTime? date;

  ProgramDay toModel(int day) => ProgramDay(
        day: day,
        date: date,
        title: title.text.trim(),
        details: details.text.trim(),
      );

  void dispose() {
    title.dispose();
    details.dispose();
  }
}
