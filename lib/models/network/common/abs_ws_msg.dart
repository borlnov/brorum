// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

/// This is the abstract class representing a websocket message. It is used to represent the
/// messages sent and received by the websocket channel service.
abstract class AbsWsMsg<M extends AbsWsMsg<M>> extends Equatable {
  /// Class constructor
  const AbsWsMsg();

  /// {@template AbsWsMsg.copyWith}
  /// The copyWith method is used to create a copy of the message with the same properties
  /// but with a different elements.
  /// {@endtemplate}
  M copyWith();

  /// {@template AbsWsMsg.toJson}
  /// The toJson method is used to convert the message to a json map.
  /// {@endtemplate}
  @mustCallSuper
  Map<String, dynamic> toJson() => {};

  /// {@template AbsWsMsg.props}
  /// The class properties.
  ///
  /// The props are used to compare the messages. They are used by the Equatable package to
  /// compare the messages and determine if they are equal or not.
  /// {@endtemplate}
  @override
  @mustCallSuper
  List<Object?> get props => [];
}
