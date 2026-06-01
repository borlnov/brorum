// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/network/circle/abs_circle_ws_msg.dart';
import 'package:brorum/models/network/circle/circle_member_model.dart';
import 'package:brorum/models/network/circle/circle_replica_info_model.dart';
import 'package:brorum/models/network/common/abs_seq_id_ws_msg.dart';
import 'package:brorum/models/network/session/session_simple_model.dart';

/// This class represents the websocket message received by the client to get the global information
/// about the circle.
class CircleGlobalInfoWsMsg extends AbsCircleWsMsg<CircleGlobalInfoWsMsg> {
  /// This is the key used to identify the circle name in the json representation of the message.
  static const String circleNameKey = "circleName";

  /// This is the key used to identify the members in the json representation of the message.
  static const String membersKey = "members";

  /// This is the key used to identify the replica information in the json representation of the
  /// message.
  static const String replicaKey = "replica";

  /// This is the key used to identify the sessions in the json representation of the message.
  static const String sessionsKey = "sessions";

  /// The name of the circle.
  final String circleName;

  /// The list of the members of the circle.
  final List<CircleMemberModel> members;

  /// The information about the replica member of the circle or null if there is no replica member.
  final CircleReplicaInfoModel? replica;

  /// The list of the sessions of the circle.
  final List<SessionSimpleModel> sessions;

  /// Class constructor
  const CircleGlobalInfoWsMsg({
    required super.eventSeqId,
    required super.circleUuid,
    required this.circleName,
    required this.members,
    required this.replica,
    required this.sessions,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleGlobalInfoWsMsg copyWith({
    int? eventSeqId,
    String? circleUuid,
    String? circleName,
    List<CircleMemberModel>? members,
    CircleReplicaInfoModel? replica,
    bool forceReplicaValue = false,
    List<SessionSimpleModel>? sessions,
  }) => CircleGlobalInfoWsMsg(
    eventSeqId: eventSeqId ?? this.eventSeqId,
    circleUuid: circleUuid ?? this.circleUuid,
    circleName: circleName ?? this.circleName,
    members: members ?? this.members,
    replica: replica ?? (forceReplicaValue ? null : this.replica),
    sessions: sessions ?? this.sessions,
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[circleNameKey] = circleName;
    json[membersKey] = members.map((member) => member.toJson()).toList();
    if (replica != null) {
      json[replicaKey] = replica!.toJson();
    }
    json[sessionsKey] = sessions.map((session) => session.toJson()).toList();
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static CircleGlobalInfoWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final circleUuid = AbsCircleWsMsg.tryToParseCircleUuidFromJson(json);
    final circleName = JsonUtility.getNotNullOnePrimaryElement<String>(
      json: json,
      key: circleNameKey,
      logger: logger,
    );
    final members = JsonUtility.getNotNullElementsList(
      json: json,
      key: membersKey,
      castElemValueFunc: CircleMemberModel.tryToParseFromJson,
      logger: logger,
    );
    final replica = JsonUtility.getOneElement(
      json: json,
      key: replicaKey,
      canBeUndefined: true,
      castValueFunc: CircleReplicaInfoModel.tryToParseFromJson,
      logger: logger,
    );
    final sessions = JsonUtility.getNotNullElementsList(
      json: json,
      key: sessionsKey,
      castElemValueFunc: SessionSimpleModel.tryToParseFromJson,
      logger: logger,
    );

    if (eventSeqId == null ||
        circleUuid == null ||
        circleName == null ||
        members == null ||
        !replica.isOk ||
        sessions == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse a CircleGlobalInfoWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleGlobalInfoWsMsg(
      eventSeqId: eventSeqId,
      circleUuid: circleUuid,
      circleName: circleName,
      members: members,
      replica: replica.value,
      sessions: sessions,
    );
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, circleName, members, replica, sessions];
}
