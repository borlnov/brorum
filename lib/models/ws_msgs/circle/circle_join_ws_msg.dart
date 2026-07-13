// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_seq_id_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/abs_circle_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/mixin_member_name_ws_msg.dart';

/// This class represents the websocket message sent by the client to ask to join a circle.
class CircleJoinWsMsg extends AbsCircleWsMsg<CircleJoinWsMsg>
    with MixinMemberNameWsMsg<CircleJoinWsMsg> {
  /// This is the key used to identify the token in the json representation of the message.
  static const String tokenKey = "token";

  /// This is the key used to identify the server port in the json representation of the message.
  static const String serverPortKey = "serverPort";

  /// A security token to verify that the client is allowed to join the circle.
  final String token;

  /// {@macro MixinMemberUuidWsMsg.memberName}
  @override
  final String memberName;

  /// The port of the http server of the member to use if the member creates a new circle, or
  /// if the member becomes a replica.
  final int? serverPort;

  /// Class constructor
  const CircleJoinWsMsg({
    required super.eventSeqId,
    required super.circleUuid,
    required this.token,
    required this.memberName,
    this.serverPort,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleJoinWsMsg copyWith({
    int? eventSeqId,
    String? circleUuid,
    String? token,
    String? memberName,
    int? serverPort,
    bool forceServerPortValue = false,
  }) => CircleJoinWsMsg(
    eventSeqId: eventSeqId ?? this.eventSeqId,
    circleUuid: circleUuid ?? this.circleUuid,
    token: token ?? this.token,
    memberName: memberName ?? this.memberName,
    serverPort: serverPort ?? (forceServerPortValue ? null : this.serverPort),
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[tokenKey] = token;
    if (serverPort != null) {
      json[serverPortKey] = serverPort;
    }
    return json;
  }

  /// Try  to parse a CircleJoinWsMsg from a json map.
  ///
  /// Return null if the json map is not valid.
  static CircleJoinWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final circleUuid = AbsCircleWsMsg.tryToParseCircleUuidFromJson(json);
    final token = JsonUtility.getNotNullOnePrimaryElement<String>(
      json: json,
      key: tokenKey,
      logger: logger,
    );
    final memberName = MixinMemberNameWsMsg.tryToParseMemberNameFromJson(json);
    final serverPortResult = JsonUtility.getOnePrimaryElement<int>(
      json: json,
      key: serverPortKey,
      canBeUndefined: true,
      logger: logger,
    );

    if (eventSeqId == null ||
        circleUuid == null ||
        token == null ||
        memberName == null ||
        !serverPortResult.isOk) {
      logger.w(
        "The json map doesn't contain the required fields to parse a CircleJoinWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleJoinWsMsg(
      eventSeqId: eventSeqId,
      circleUuid: circleUuid,
      token: token,
      memberName: memberName,
      serverPort: serverPortResult.value,
    );
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, token, serverPort];
}
