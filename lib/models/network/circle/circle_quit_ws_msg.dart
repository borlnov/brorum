// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/network/circle/abs_circle_ws_msg.dart';
import 'package:brorum/models/network/common/abs_seq_id_ws_msg.dart';

/// This class represents the websocket message send by the client to quit a circle.
class CircleQuitWsMsg extends AbsCircleWsMsg<CircleQuitWsMsg> {
  /// Class constructor
  const CircleQuitWsMsg({required super.eventSeqId, required super.circleUuid});

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleQuitWsMsg copyWith({int? eventSeqId, String? circleUuid}) => CircleQuitWsMsg(
    eventSeqId: eventSeqId ?? this.eventSeqId,
    circleUuid: circleUuid ?? this.circleUuid,
  );

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static CircleQuitWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final circleUuid = AbsCircleWsMsg.tryToParseCircleUuidFromJson(json);
    if (eventSeqId == null || circleUuid == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a CircleQuitWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleQuitWsMsg(eventSeqId: eventSeqId, circleUuid: circleUuid);
  }
}
