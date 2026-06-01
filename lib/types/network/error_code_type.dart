// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';

/// This enum represents the error code of an error message.
enum ErrorCodeType with MixinStringValueType {
  /// The error is unknown.
  unknownError(stringValueOverride: "unknown");

  /// {@macro act_dart_utility.MixinStringValueType.stringValueOverride}
  @override
  final String? stringValueOverride;

  /// Enum constructor
  const ErrorCodeType({this.stringValueOverride});

  /// Try to parse a ErrorCodeType from a string value.
  ///
  /// Return null if the string value is not valid.
  static ErrorCodeType tryToParseFromStringValue(String value) {
    final parsedError = MixinStringValueType.tryToParseFromStringValue<ErrorCodeType>(
      values: ErrorCodeType.values,
      value: value,
    );

    if (parsedError == null) {
      appLogger().w("The string value '$value' is not a valid ErrorCodeType");
      return ErrorCodeType.unknownError;
    }

    return parsedError;
  }
}
