// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/mixin_member_name_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/mixin_member_uuid_ws_msg.dart';

/// This class represents a member of a circle.
class CircleMemberModel extends AbsWsMsg<CircleMemberModel>
    with MixinMemberUuidWsMsg<CircleMemberModel>, MixinMemberNameWsMsg<CircleMemberModel> {
  /// {@macro MixinMemberUuidWsMsg.memberUuid}
  @override
  final String memberUuid;

  /// {@macro MixinMemberNameWsMsg.memberName}
  @override
  final String memberName;

  /// Class constructor
  const CircleMemberModel({required this.memberUuid, required this.memberName});

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleMemberModel copyWith({String? memberUuid, String? memberName}) => CircleMemberModel(
    memberUuid: memberUuid ?? this.memberUuid,
    memberName: memberName ?? this.memberName,
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[MixinMemberUuidWsMsg.memberUuidKey] = memberUuid;
    json[MixinMemberNameWsMsg.memberNameKey] = memberName;
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static CircleMemberModel? tryToParseFromJson(Map<String, dynamic> json) {
    final memberUuid = MixinMemberUuidWsMsg.tryToParseMemberUuidFromJson(json);
    final memberName = MixinMemberNameWsMsg.tryToParseMemberNameFromJson(json);
    if (memberUuid == null || memberName == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a CircleMemberModel, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleMemberModel(memberUuid: memberUuid, memberName: memberName);
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, memberUuid, memberName];
}
