// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/network/common/abs_ws_msg.dart';
import 'package:brorum/models/network/session/session_member_model.dart';
import 'package:brorum/types/network/session_role_privacy.dart';
import 'package:flutter/foundation.dart';

/// This mixin is used to add the basic information about a session to a websocket message related to
/// sessions.
mixin MixinSimpleSessionWsMsg<M extends AbsWsMsg<M>> on AbsWsMsg<M> {
  /// This is the key used to identify the session uuid in the json representation of the message.
  static const String sessionUuidKey = "sessionUuid";

  /// This is the key used to identify the session name in the json representation of the message.
  static const String sessionNameKey = "sessionName";

  /// This is the key used to identify who may organise the session in the json representation of
  /// the message.
  static const String whoMayOrganiseKey = "whoMayOrganise";

  /// This is the key used to identify who may participate to the session in the json representation
  /// of the message.
  static const String whoMayParticipateKey = "whoMayParticipate";

  /// This is the key used to identify who may read the session in the json representation of the
  /// message.
  static const String whoMayReadKey = "whoMayRead";

  /// This is the key used to identify the members in the json representation of the message.
  static const String membersKey = "members";

  /// {@template MixinMemberUuidWsMsg.sessionUuid}
  /// The uuid of the session.
  /// {@endtemplate}
  String get sessionUuid;

  /// {@template MixinMemberUuidWsMsg.sessionName}
  /// The name of the session.
  /// {@endtemplate}
  String get sessionName;

  /// {@template MixinMemberUuidWsMsg.whoMayOrganise}
  /// Who may organise the session.
  /// {@endtemplate}
  SessionRolePrivacy get whoMayOrganise;

  /// {@template MixinMemberUuidWsMsg.whoMayParticipate}
  /// Who may participate the session.
  /// {@endtemplate}
  SessionRolePrivacy get whoMayParticipate;

  /// {@template MixinMemberUuidWsMsg.whoMayRead}
  /// Who may read the session.
  /// {@endtemplate}
  SessionRolePrivacy get whoMayRead;

  /// {@template MixinMemberUuidWsMsg.members}
  /// The members of the session.
  /// {@endtemplate}
  List<SessionMemberModel> get members;

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[sessionUuidKey] = sessionUuid;
    json[sessionNameKey] = sessionName;
    json[whoMayOrganiseKey] = whoMayOrganise.stringValue;
    json[whoMayParticipateKey] = whoMayParticipate.stringValue;
    json[whoMayReadKey] = whoMayRead.stringValue;
    json[membersKey] = members.map((member) => member.toJson()).toList();
    return json;
  }

  /// Try to parse a session uuid from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static String? tryToParseSessionUuidFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOnePrimaryElement<String>(
        json: json,
        key: sessionUuidKey,
        logger: appLogger(),
      );

  /// Try to parse a session name from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static String? tryToParseSessionNameFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOnePrimaryElement<String>(
        json: json,
        key: sessionNameKey,
        logger: appLogger(),
      );

  /// Try to parse a who may organise from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static SessionRolePrivacy? tryToParseWhoMayOrganiseFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOneElement(
        json: json,
        key: whoMayOrganiseKey,
        castValueFunc: SessionRolePrivacy.tryToParseFromStringValue,
        logger: appLogger(),
      );

  /// Try to parse a who may participate from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static SessionRolePrivacy? tryToParseWhoMayParticipateFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOneElement(
        json: json,
        key: whoMayParticipateKey,
        castValueFunc: SessionRolePrivacy.tryToParseFromStringValue,
        logger: appLogger(),
      );

  /// Try to parse a who may read from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static SessionRolePrivacy? tryToParseWhoMayReadFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOneElement(
        json: json,
        key: whoMayReadKey,
        castValueFunc: SessionRolePrivacy.tryToParseFromStringValue,
        logger: appLogger(),
      );

  /// Try to parse a members list from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static List<SessionMemberModel>? tryToParseMembersFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullElementsList(
        json: json,
        key: membersKey,
        castElemValueFunc: SessionMemberModel.tryToParseFromJson,
        logger: appLogger(),
      );

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [
    ...super.props,
    sessionUuid,
    sessionName,
    whoMayOrganise,
    whoMayParticipate,
    whoMayRead,
    members,
  ];
}
