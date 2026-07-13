// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/mixin_member_uuid_ws_msg.dart';
import 'package:brorum/types/network/session_member_role_type.dart';

/// This class represents a member of a session.
class SessionMemberModel extends AbsWsMsg<SessionMemberModel>
    with MixinMemberUuidWsMsg<SessionMemberModel> {
  /// This is the key used to identify the role in the json representation of the message.
  static const String roleKey = "role";

  /// {@macro MixinMemberUuidWsMsg.memberUuid}
  @override
  final String memberUuid;

  /// The role of the member in the session.
  final SessionMemberRoleType role;

  /// Class constructor
  const SessionMemberModel({required this.memberUuid, required this.role});

  /// {@macro AbsWsMsg.copyWith}
  @override
  SessionMemberModel copyWith({String? memberUuid, SessionMemberRoleType? role}) =>
      SessionMemberModel(memberUuid: memberUuid ?? this.memberUuid, role: role ?? this.role);

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[roleKey] = role.stringValue;
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static SessionMemberModel? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final memberUuid = MixinMemberUuidWsMsg.tryToParseMemberUuidFromJson(json);
    final role = JsonUtility.getNotNullOneElement(
      json: json,
      key: roleKey,
      castValueFunc: SessionMemberRoleType.tryToParseFromStringValue,
      logger: logger,
    );

    if (memberUuid == null || role == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse a SessionMemberModel, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return SessionMemberModel(memberUuid: memberUuid, role: role);
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, memberUuid, role];
}
