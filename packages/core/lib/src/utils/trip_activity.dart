import '../models/enums.dart';
import '../strings/app_strings.dart';

/// Labels and ids for gatherings and milestones (supervisor mode, family page).
abstract final class TripActivityRules {
  static String gatheringType(GatheringType t) => switch (t) {
    GatheringType.visit => SupervisorModeStrings.typeVisit,
    GatheringType.bus => SupervisorModeStrings.typeBus,
    GatheringType.airport => SupervisorModeStrings.typeAirport,
    GatheringType.hotelReturn => SupervisorModeStrings.typeHotelReturn,
    GatheringType.other => SupervisorModeStrings.typeOther,
  };

  /// The fixed milestones, in trip order (custom ones come on top of these).
  static const milestoneOrder = [
    MilestoneKey.airport,
    MilestoneKey.arrivedJeddah,
    MilestoneKey.hotelMakkah,
    MilestoneKey.umrahDone,
    MilestoneKey.toMadinah,
    MilestoneKey.hotelMadinah,
    MilestoneKey.return_,
  ];

  static String milestoneLabel(MilestoneKey k) => switch (k) {
    MilestoneKey.airport => MilestoneStrings.airport,
    MilestoneKey.arrivedJeddah => MilestoneStrings.arrivedJeddah,
    MilestoneKey.hotelMakkah => MilestoneStrings.hotelMakkah,
    MilestoneKey.umrahDone => MilestoneStrings.umrahDone,
    MilestoneKey.toMadinah => MilestoneStrings.toMadinah,
    MilestoneKey.hotelMadinah => MilestoneStrings.hotelMadinah,
    MilestoneKey.return_ => MilestoneStrings.returnHome,
    MilestoneKey.custom => SupervisorModeStrings.customMilestone,
  };

  /// Doc id of a fixed milestone: its stored key, so two supervisors tapping
  /// the same one write one doc (and one push). Custom ones get a random id.
  static String milestoneId(MilestoneKey k) => switch (k) {
    MilestoneKey.return_ => 'return',
    MilestoneKey.arrivedJeddah => 'arrived_jeddah',
    MilestoneKey.hotelMakkah => 'hotel_makkah',
    MilestoneKey.umrahDone => 'umrah_done',
    MilestoneKey.toMadinah => 'to_madinah',
    MilestoneKey.hotelMadinah => 'hotel_madinah',
    _ => k.name,
  };
}
