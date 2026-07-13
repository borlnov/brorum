// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:flutter/foundation.dart';

/// This mixin is used to add the member uuid to a websocket message related to circles.
mixin MixinMemberUuidWsMsg<M extends AbsWsMsg<M>> on AbsWsMsg<M> {
  /// This is the key used to identify the member uuid in the json representation of the message.
  static const String memberUuidKey = "memberUuid";

  /// {@template MixinMemberUuidWsMsg.memberUuid}
  /// The uuid of the member
  /// {@endtemplate}
  String get memberUuid;

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[memberUuidKey] = memberUuid;
    return json;
  }

  /// Try to parse a member uuid from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static String? tryToParseMemberUuidFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOnePrimaryElement<String>(
        json: json,
        key: memberUuidKey,
        logger: appLogger(),
      );

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, memberUuid];
}
