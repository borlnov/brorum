// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';

/// This enum represents the role of a member in a session.
enum SessionMemberRoleType with MixinStringValueType {
  /// The organiser of the session. There can be multiple organisers per session.
  organiser,

  /// A participant of the session. There can be multiple participants per session.
  participant,

  /// A reader of the session. There can be multiple readers per session.
  reader;

  /// Enum constructor
  const SessionMemberRoleType();

  /// Try to parse a SessionMemberRoleType from a string value.
  ///
  /// Return null if the string value is not valid.
  static SessionMemberRoleType? tryToParseFromStringValue(String value) =>
      MixinStringValueType.tryToParseFromStringValue<SessionMemberRoleType>(
        values: SessionMemberRoleType.values,
        value: value,
      );
}
