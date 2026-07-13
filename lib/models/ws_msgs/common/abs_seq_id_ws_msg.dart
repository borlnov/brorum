// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:flutter/foundation.dart';

/// This is the abstract class representing a websocket message with an event sequence id.
abstract class AbsSeqIdWsMsg<M extends AbsSeqIdWsMsg<M>> extends AbsWsMsg<M> {
  /// The key used to identify the event sequence id in the json map.
  static const String eventSeqIdKey = "eventSeqId";

  /// The event sequence id is used to identify the message and make it unique.
  ///
  /// It is incremented for each message sent
  final int eventSeqId;

  /// Class constructor
  const AbsSeqIdWsMsg({required this.eventSeqId});

  /// {@macro AbsWsMsg.copyWith}
  @override
  M copyWith({int? eventSeqId});

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[eventSeqIdKey] = eventSeqId;
    return json;
  }

  /// Try to parse an event sequence id from a json map.
  ///
  /// Return null if the json map is not valid.
  @protected
  static int? tryToParseEventSeqIdFromJson(Map<String, dynamic> json) =>
      JsonUtility.getNotNullOnePrimaryElement<int>(
        json: json,
        key: eventSeqIdKey,
        logger: appLogger(),
      );

  /// {@template AbsWsMsg.props}
  /// The class properties.
  ///
  /// The props are used to compare the messages. They are used by the Equatable package to
  /// compare the messages and determine if they are equal or not.
  /// {@endtemplate}
  @override
  List<Object?> get props => [...super.props, eventSeqId];
}
