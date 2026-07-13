// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/circle/abs_circle_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/abs_seq_id_ws_msg.dart';

/// This class represents the websocket message sent by the client to request a synchronization with
/// the server.
class SyncRequestWsMsg extends AbsCircleWsMsg<SyncRequestWsMsg> {
  /// The key used to identify the last event sequence id received by the client in the json
  /// representation of the message.
  static const String lastEventSeqIdReceivedKey = "lastEventSeqIdReceived";

  /// The last event sequence id received by the client.
  final int lastEventSeqIdReceived;

  /// Class constructor
  const SyncRequestWsMsg({
    required super.eventSeqId,
    required super.circleUuid,
    required this.lastEventSeqIdReceived,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  SyncRequestWsMsg copyWith({int? eventSeqId, String? circleUuid, int? lastEventSeqIdReceived}) =>
      SyncRequestWsMsg(
        eventSeqId: eventSeqId ?? this.eventSeqId,
        circleUuid: circleUuid ?? this.circleUuid,
        lastEventSeqIdReceived: lastEventSeqIdReceived ?? this.lastEventSeqIdReceived,
      );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[lastEventSeqIdReceivedKey] = lastEventSeqIdReceived;
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static SyncRequestWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final circleUuid = AbsCircleWsMsg.tryToParseCircleUuidFromJson(json);
    final lastEventSeqIdReceived = JsonUtility.getNotNullOnePrimaryElement<int>(
      json: json,
      key: lastEventSeqIdReceivedKey,
      logger: logger,
    );
    if (eventSeqId == null || circleUuid == null || lastEventSeqIdReceived == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse a SyncRequestWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return SyncRequestWsMsg(
      eventSeqId: eventSeqId,
      circleUuid: circleUuid,
      lastEventSeqIdReceived: lastEventSeqIdReceived,
    );
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, lastEventSeqIdReceived];
}
