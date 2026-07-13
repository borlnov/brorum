// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/circle/circle_global_info_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/circle_my_info_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/abs_seq_id_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:brorum/types/network/circles_ws_event.dart';

/// This class represents the websocket message received by the replica to get the events to
/// replicate for backup safety.
class ReplicaInfoWsMsg extends AbsSeqIdWsMsg<ReplicaInfoWsMsg> {
  /// This is the key used to identify the replicated event in the json map.
  static const String replicatedEventKey = 'replicatedEvent';

  /// This is the key used to identify the replicated data in the json map.
  static const String replicatedDataKey = 'replicatedData';

  /// The event that is replicated.
  final CirclesWsEvent replicatedEvent;

  /// The data that is replicated.
  final AbsWsMsg replicatedData;

  /// Class constructor
  const ReplicaInfoWsMsg({
    required super.eventSeqId,
    required this.replicatedEvent,
    required this.replicatedData,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  ReplicaInfoWsMsg copyWith({
    int? eventSeqId,
    CirclesWsEvent? replicatedEvent,
    AbsWsMsg? replicatedData,
  }) => ReplicaInfoWsMsg(
    eventSeqId: eventSeqId ?? this.eventSeqId,
    replicatedEvent: replicatedEvent ?? this.replicatedEvent,
    replicatedData: replicatedData ?? this.replicatedData,
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[replicatedEventKey] = replicatedEvent.name;
    json[replicatedDataKey] = replicatedData.toJson();
    return json;
  }

  /// Get the replicated data as the expected type, based on the replicated event.
  ///
  /// If the replicated data is not of the expected type, it returns null.
  T? getReplicatedDataAs<T extends AbsWsMsg<T>>() {
    if (replicatedData is! T) {
      appLogger().w(
        "The replicated data is not of the expected type. expected: $T, actual: "
        "${replicatedData.runtimeType}",
      );
      return null;
    }

    return replicatedData as T;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static ReplicaInfoWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final replicatedEvent = JsonUtility.getNotNullOneElement(
      json: json,
      key: replicatedEventKey,
      castValueFunc: CirclesWsEvent.tryToParseFromValue,
      logger: logger,
    );
    if (eventSeqId == null || replicatedEvent == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse a ReplicaInfoWsMsg, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    final replicatedData = JsonUtility.getNotNullOneElement<AbsWsMsg, Map<String, dynamic>>(
      json: json,
      key: replicatedDataKey,
      castValueFunc: (toCast) =>
          _tryToParseReplicatedDataFromJson(event: replicatedEvent, json: toCast),
      logger: logger,
    );
    if (replicatedData == null) {
      logger.w(
        "The json map doesn't contain the required $replicatedDataKey to parse a ReplicaInfoWsMsg, "
        "or some fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return ReplicaInfoWsMsg(
      eventSeqId: eventSeqId,
      replicatedEvent: replicatedEvent,
      replicatedData: replicatedData,
    );
  }

  /// Try to parse the replicated data from a json map, based on the replicated event.
  ///
  /// If the json map is not valid, it returns null.
  static AbsWsMsg? _tryToParseReplicatedDataFromJson({
    required CirclesWsEvent event,
    required Map<String, dynamic> json,
  }) => switch (event) {
    // Those event are not expected to be replicated, so we return null for them.
    CirclesWsEvent.circleJoin => null,
    CirclesWsEvent.circleQuit => null,
    CirclesWsEvent.replicaInfo => null,
    CirclesWsEvent.syncRequest => null,
    CirclesWsEvent.sessionCreate => null,
    CirclesWsEvent.sessionUpdate => null,
    CirclesWsEvent.sessionClose => null,
    CirclesWsEvent.sessionJoin => null,
    CirclesWsEvent.sessionQuit => null,
    CirclesWsEvent.voteUpdate => null,
    CirclesWsEvent.voteSubmit => null,
    CirclesWsEvent.voteSubmitUpdate => null,
    CirclesWsEvent.error => null,

    // Those events are expected to be replicated, so we try to parse the json map as the expected
    // type for each event.
    CirclesWsEvent.circleMyInfo => CircleMyInfoWsMsg.tryToParseFromJson(json),
    CirclesWsEvent.circleGlobalInfo => CircleGlobalInfoWsMsg.tryToParseFromJson(json),
    CirclesWsEvent.sessionInfo => null, // TODO(brolandeau): implement this
    CirclesWsEvent.voteCreate => null, // TODO(brolandeau): implement this
    CirclesWsEvent.voteInfo => null, // TODO(brolandeau): implement this
    CirclesWsEvent.voteClose => null, // TODO(brolandeau): implement this
    CirclesWsEvent.voteSubmitInfo => null, // TODO(brolandeau): implement this
    CirclesWsEvent.voteResult => null, // TODO(brolandeau): implement this
  };

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, replicatedEvent, replicatedData];
}
