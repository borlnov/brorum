// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

/// This class represents the information of a circle that is needed to connect to it.
class CircleInfoModel extends Equatable {
  /// The uuid of the circle.
  final String uuid;

  /// The token of the circle.
  final String token;

  /// Class constructor
  const CircleInfoModel({required this.uuid, required this.token});

  /// Generate a new circle info model with a random uuid and token.
  CircleInfoModel.generate() : uuid = const Uuid().v1(), token = const Uuid().v1();

  /// Create a copy of the model with the given properties replaced by the new values.
  CircleInfoModel copyWith({String? uuid, String? token}) =>
      CircleInfoModel(uuid: uuid ?? this.uuid, token: token ?? this.token);

  /// The properties of the model.
  @override
  List<Object?> get props => [uuid, token];
}
