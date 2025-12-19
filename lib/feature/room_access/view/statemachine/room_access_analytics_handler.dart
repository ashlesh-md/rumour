import 'package:rumour/feature/room_access/view/statemachine/room_access_event.dart';
import 'package:rumour/feature/room_access/view/statemachine/room_access_state.dart';
import 'package:statemachine/contract/analytics_event_handler.dart';

class RoomAccessAnalyticsHandler
    extends AnalyticsEventHandler<RoomAccessEvent, RoomAccessState> {
  @override
  Map<String, dynamic>? getEventParams(
    RoomAccessEvent event,
    RoomAccessState state,
  ) {
    return null;
  }

  @override
  void sendEvent(RoomAccessEvent event, RoomAccessState state) {}
}
