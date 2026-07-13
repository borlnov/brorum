// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_dart_value_keeper/act_dart_value_keeper.dart';
import 'package:brorum/managers/http/bro_http_server_manager.dart';
import 'package:brorum/models/network/circle_info_model.dart';
import 'package:brorum/models/network/circle_shared_handler.dart';
import 'package:flutter/foundation.dart';

/// This watcher is responsible for watching the shared data of the circles.
class CirclesSharedWatcher extends SharedWatcher<CircleSharedHandler> {
  /// The default threshold for the watcher to to stop the server instance if there is no more
  /// circle.
  static const Duration _defaultThreshold = Duration(seconds: 5);

  /// The http server manager of the application.
  final BroHttpServerManager httpServerManager;

  /// Class constructor
  CirclesSharedWatcher({required this.httpServerManager})
    : super(thresholdDuration: _defaultThreshold);

  /// {@macro act_dart_utility.SharedWatcher.generateHandler}
  ///
  /// We expect the [circleInfo] to be not null or it will crash.
  @override
  @protected
  CircleSharedHandler generateHandler({CircleInfoModel? circleInfo}) =>
      CircleSharedHandler(watcher: this, circleInfo: circleInfo!);

  /// {@macro act_dart_utility.SharedWatcher.generateHandler}
  CircleSharedHandler generateCicleHandler({required CircleInfoModel circleInfo}) =>
      generateHandler(circleInfo: circleInfo);

  /// {@macro act_dart_utility.SharedWatcher.atFirstHandler}
  @override
  Future<void> atFirstHandler() async {
    await httpServerManager.restartServer();
  }

  /// True if the server is currently running, false otherwise.
  Future<bool> isServerRunning() async => httpServerManager.isServerRunning();

  @override
  Future<void> whenNoMoreHandler() async {
    await httpServerManager.stopServer();
  }
}
