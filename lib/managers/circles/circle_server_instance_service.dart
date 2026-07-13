// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_life_cycle/act_life_cycle.dart';
import 'package:brorum/models/network/circle_shared_handler.dart';

/// This service is responsible for managing the server instance of a circle.
///
/// It will be created with the circle.
class CircleServerInstanceService extends AbsWithLifeCycle {
  /// The handler of the circle, used to manage the shared data of the circle.
  final CircleSharedHandler handler;

  /// Class constructor
  const CircleServerInstanceService({required this.handler}) : super();
}
