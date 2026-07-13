// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:brorum/models/network/circle_info_model.dart';

/// This handler is responsible for handling the shared data of the circles.
class CircleSharedHandler extends SharedHandler {
  /// The info linked to the circle.
  final CircleInfoModel circleInfo;

  /// Class constructor
  CircleSharedHandler({required SharedWatcher watcher, required this.circleInfo}) : super(watcher);
}
