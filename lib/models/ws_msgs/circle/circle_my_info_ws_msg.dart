// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/circle/abs_circle_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/abs_seq_id_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/mixin_member_uuid_ws_msg.dart';

/// This class represents the websocket message received by the client to get the information about
/// itself in the circle.
class CircleMyInfoWsMsg extends AbsCircleWsMsg<CircleMyInfoWsMsg>
    with MixinMemberUuidWsMsg<CircleMyInfoWsMsg> {
  /// {@macro MixinMemberUuidWsMsg.memberUuid}
  @override
  final String memberUuid;

  /// Class constructor
  const CircleMyInfoWsMsg({
    required super.eventSeqId,
    required super.circleUuid,
    required this.memberUuid,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleMyInfoWsMsg copyWith({int? eventSeqId, String? circleUuid, String? memberUuid}) =>
      CircleMyInfoWsMsg(
        eventSeqId: eventSeqId ?? this.eventSeqId,
        circleUuid: circleUuid ?? this.circleUuid,
        memberUuid: memberUuid ?? this.memberUuid,
      );

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static CircleMyInfoWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final circleUuid = AbsCircleWsMsg.tryToParseCircleUuidFromJson(json);
    final memberUuid = MixinMemberUuidWsMsg.tryToParseMemberUuidFromJson(json);
    if (eventSeqId == null || circleUuid == null || memberUuid == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a CircleMyInfoWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleMyInfoWsMsg(
      eventSeqId: eventSeqId,
      circleUuid: circleUuid,
      memberUuid: memberUuid,
    );
  }
}
