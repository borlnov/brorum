// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';

/// This enum represents the privacy level of a session role.
enum SessionRolePrivacy with MixinStringValueType {
  /// Only the specific members can have this role.
  specificMembers,

  /// Everyone can have this role.
  everyone;

  /// Enum constructor
  const SessionRolePrivacy();

  /// Try to parse a SessionRolePrivacy from a string value.
  ///
  /// Return null if the string value is not valid.
  static SessionRolePrivacy? tryToParseFromStringValue(String value) =>
      MixinStringValueType.tryToParseFromStringValue<SessionRolePrivacy>(
        values: SessionRolePrivacy.values,
        value: value,
      );
}
