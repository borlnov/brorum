// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/network/common/abs_seq_id_ws_msg.dart';
import 'package:flutter/foundation.dart';

/// This is the abstract class representing a websocket message related to circles
abstract class AbsCircleWsMsg<M extends AbsCircleWsMsg<M>> extends AbsSeqIdWsMsg<M> {
  /// The key used to identify the circle uuid in the json representation of the message.
  static const String circleUuidKey = "circleUuid";

  /// The circle uuid is used to identify the circle related to the message.
  final String circleUuid;

  /// Class constructor
  const AbsCircleWsMsg({required super.eventSeqId, required this.circleUuid});

  /// {@macro AbsWsMsg.copyWith}
  @override
  M copyWith({int? eventSeqId, String? circleUuid});

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[circleUuidKey] = circleUuid;
    return json;
  }

  /// Try to parse a circle uuid from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static String? tryToParseCircleUuidFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOnePrimaryElement<String>(
        json: json,
        key: circleUuidKey,
        logger: appLogger(),
      );

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, circleUuid];
}
