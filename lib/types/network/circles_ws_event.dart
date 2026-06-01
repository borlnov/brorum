// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';

/// This enum represents the different events that can be sent by the circles websocket api.
enum CirclesWsEvent with MixinStringValueType {
  /// Sent by a client to join a circle
  circleJoin,

  /// Contains the circle info linked to the member which sent the message
  circleMyInfo,

  /// Contains all the info linked to a circle
  circleGlobalInfo,

  /// Sent by a client to quit a circle
  circleQuit,

  /// Sent by a client to create a new session in a circle
  sessionCreate,

  /// Contains all the info linked to a session
  sessionInfo,

  /// sent by an organiser to update the session info (session name, who may organise, who may
  /// participate, who may read, etc.)
  sessionUpdate,

  /// Sent by an organiser to close a session
  sessionClose,

  /// Sent by a client to join a session
  sessionJoin,

  /// Sent by a client to quit a session
  sessionQuit,

  /// Sent by an organiser to create a new vote in a session
  voteCreate,

  /// Contains all the info linked to a vote
  voteInfo,

  /// Sent by an organiser to update the vote info (vote name, vote description, etc.)
  voteUpdate,

  /// Sent by an organiser to close a vote
  voteClose,

  /// Sent by a participant to submit their vote
  voteSubmit,

  /// Contains the info linked to a vote submit (the values of the vote submit, etc.)
  voteSubmitInfo,

  /// Sent by a participant to update their vote submit
  voteSubmitUpdate,

  /// Contains the result of a vote
  voteResult,

  /// Sent by the server to update the replica info
  replicaInfo,

  /// Sent by a client to request the sync of the circle info, sessions info, votes info, etc. (for
  /// example when a client becomes the replica, it can send this message to the server to request
  /// the sync of all the info of the circle)
  syncRequest,

  /// Sent by the server to notify an error to a client
  error;

  /// {@macro act_dart_utility.MixinStringValueType.stringValueOverride}
  @override
  final String? stringValueOverride;

  /// Enum constructor
  // Static value, not used but required by the MixinStringValueType
  // ignore: unused_element_parameter
  const CirclesWsEvent({this.stringValueOverride});

  /// Parse the [CirclesWsEvent] from the [value] given.
  ///
  /// Return null if [value] is null or unknown
  static CirclesWsEvent? tryToParseFromValue(String value) =>
      MixinStringValueType.tryToParseFromStringValue(value: value, values: values);
}
