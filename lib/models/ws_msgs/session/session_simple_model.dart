// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:brorum/models/ws_msgs/session/mixin_simple_session_ws_msg.dart';
import 'package:brorum/models/ws_msgs/session/session_member_model.dart';
import 'package:brorum/types/network/session_role_privacy.dart';

/// This class represents a simple session, with only the basic information about the session and
/// its members.
class SessionSimpleModel extends AbsWsMsg<SessionSimpleModel>
    with MixinSimpleSessionWsMsg<SessionSimpleModel> {
  /// {@macro MixinMemberUuidWsMsg.sessionUuid}
  @override
  final String sessionUuid;

  /// {@macro MixinMemberUuidWsMsg.sessionName}
  @override
  final String sessionName;

  /// {@macro MixinMemberUuidWsMsg.whoMayOrganise}
  @override
  final SessionRolePrivacy whoMayOrganise;

  /// {@macro MixinMemberUuidWsMsg.whoMayParticipate}
  @override
  final SessionRolePrivacy whoMayParticipate;

  /// {@macro MixinMemberUuidWsMsg.whoMayRead}
  @override
  final SessionRolePrivacy whoMayRead;

  /// {@macro MixinMemberUuidWsMsg.members}
  @override
  final List<SessionMemberModel> members;

  /// Class constructor
  const SessionSimpleModel({
    required this.sessionUuid,
    required this.sessionName,
    required this.whoMayOrganise,
    required this.whoMayParticipate,
    required this.whoMayRead,
    required this.members,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  SessionSimpleModel copyWith({
    String? sessionUuid,
    String? sessionName,
    SessionRolePrivacy? whoMayOrganise,
    SessionRolePrivacy? whoMayParticipate,
    SessionRolePrivacy? whoMayRead,
    List<SessionMemberModel>? members,
  }) => SessionSimpleModel(
    sessionUuid: sessionUuid ?? this.sessionUuid,
    sessionName: sessionName ?? this.sessionName,
    whoMayOrganise: whoMayOrganise ?? this.whoMayOrganise,
    whoMayParticipate: whoMayParticipate ?? this.whoMayParticipate,
    whoMayRead: whoMayRead ?? this.whoMayRead,
    members: members ?? this.members,
  );

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static SessionSimpleModel? tryToParseFromJson(Map<String, dynamic> json) {
    final sessionUuid = MixinSimpleSessionWsMsg.tryToParseSessionUuidFromJson(json);
    final sessionName = MixinSimpleSessionWsMsg.tryToParseSessionNameFromJson(json);
    final whoMayOrganise = MixinSimpleSessionWsMsg.tryToParseWhoMayOrganiseFromJson(json);
    final whoMayParticipate = MixinSimpleSessionWsMsg.tryToParseWhoMayParticipateFromJson(json);
    final whoMayRead = MixinSimpleSessionWsMsg.tryToParseWhoMayReadFromJson(json);
    final members = MixinSimpleSessionWsMsg.tryToParseMembersFromJson(json);

    if (sessionUuid == null ||
        sessionName == null ||
        whoMayOrganise == null ||
        whoMayParticipate == null ||
        whoMayRead == null ||
        members == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a SessionSimpleModel, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return SessionSimpleModel(
      sessionUuid: sessionUuid,
      sessionName: sessionName,
      whoMayOrganise: whoMayOrganise,
      whoMayParticipate: whoMayParticipate,
      whoMayRead: whoMayRead,
      members: members,
    );
  }
}
