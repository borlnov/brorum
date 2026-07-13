// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:equatable/equatable.dart';

/// This class represents the configuration of the circles.
class CirclesTokenConfig extends Equatable {
  /// The json key of the token size in the json map.
  static const _sizeJsonKey = "size";

  /// The json key of the add special characters in the json map.
  static const _addSpecialCharsJsonKey = "addSpecialChars";

  /// The size of the token used to identify the circles, in number of characters.
  final int size;

  /// Whether the token used to identify the circles should contain special characters or not.
  final bool addSpecialChars;

  /// Class constructor
  const CirclesTokenConfig({required this.size, required this.addSpecialChars});

  /// Create a copy of this config with the given parameters changed.
  CirclesTokenConfig copyWith({int? size, bool? addSpecialChars}) => CirclesTokenConfig(
    size: size ?? this.size,
    addSpecialChars: addSpecialChars ?? this.addSpecialChars,
  );

  /// Try to parse a [CirclesTokenConfig] from a json map, and return null if the json map doesn't
  /// contain the required fields or if some fields have an invalid type.
  static CirclesTokenConfig? tryToParseFromJson(Map<String, dynamic> json) {
    final size = JsonUtility.getNotNullOnePrimaryElement<int>(
      json: json,
      key: _sizeJsonKey,
      logger: appLogger(),
    );
    final addSpecialChars = JsonUtility.getNotNullOnePrimaryElement<bool>(
      json: json,
      key: _addSpecialCharsJsonKey,
      logger: appLogger(),
    );
    if (size == null || addSpecialChars == null) {
      appLogger().w(
        "The json map doesn't contain the required fields to parse a CirclesTokenConfig, or some "
        "fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CirclesTokenConfig(size: size, addSpecialChars: addSpecialChars);
  }

  /// Class properties
  @override
  List<Object?> get props => [size, addSpecialChars];
}
