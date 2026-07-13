// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/circles_token_config.dart';
import 'package:equatable/equatable.dart';

/// This class represents the configuration of the circles.
class CirclesConfig extends Equatable {
  /// The json key of the token config in the json map.
  static const _tokenJsonKey = "token";

  /// The token config of the circles.
  final CirclesTokenConfig tokenConfig;

  /// Class constructor
  const CirclesConfig({required this.tokenConfig});

  /// Create a copy of this config with the given parameters changed.
  CirclesConfig copyWith({CirclesTokenConfig? tokenConfig}) =>
      CirclesConfig(tokenConfig: tokenConfig ?? this.tokenConfig);

  /// Try to parse a [CirclesConfig] from a json map, and return null if the json map doesn't
  /// contain the required fields or if some fields have an invalid type.
  static CirclesConfig? tryToParseFromJson(Map<String, dynamic> json) {
    final circleTokenConfig =
        JsonUtility.getNotNullOneElement<CirclesTokenConfig, Map<String, dynamic>>(
          json: json,
          key: _tokenJsonKey,
          castValueFunc: CirclesTokenConfig.tryToParseFromJson,
          logger: appLogger(),
        );
    if (circleTokenConfig == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a CirclesConfig, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CirclesConfig(tokenConfig: circleTokenConfig);
  }

  /// Class properties
  @override
  List<Object?> get props => [tokenConfig];
}
