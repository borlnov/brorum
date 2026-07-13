// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:act_life_cycle/act_life_cycle.dart';
import 'package:act_logger_manager/act_logger_manager.dart';
import 'package:brorum/managers/circles/network/circles_shared_watcher.dart';
import 'package:brorum/managers/http/bro_http_server_manager.dart';
import 'package:brorum/models/network/circle_info_model.dart';
import 'package:brorum/models/network/circle_shared_handler.dart';

/// This builds the [CirclesNetworkManager]
class CirclesNetworkBuilder extends AbsLifeCycleFactory<CirclesNetworkManager> {
  /// Class constructor
  const CirclesNetworkBuilder() : super(CirclesNetworkManager.new);

  @override
  List<Type> dependsOn() => [LoggerManager, BroHttpServerManager];
}

/// This manager is responsible for managing the network of the circles.
class CirclesNetworkManager extends AbsWithLifeCycle {
  /// Logger category for this manager
  static const String _loggerCategory = "circles/network";

  /// This is the logs helper of the manager
  late final LogsHelper _logsHelper;

  late final CirclesSharedWatcher _sharedWatcher;

  /// Class constructor
  CirclesNetworkManager() : super();

  /// {@macro act_life_cycle.MixinWithLifeCycle.initLifeCycle}
  @override
  Future<void> initLifeCycle() async {
    await super.initLifeCycle();

    _logsHelper = LogsHelper(category: _loggerCategory);

    _sharedWatcher = CirclesSharedWatcher(
      httpServerManager: globalGetIt().get<BroHttpServerManager>(),
    );
  }

  /// This method is used to check if the server is currently running.
  Future<bool> isServerRunning() async => _sharedWatcher.isServerRunning();

  /// This method is used to generate a handler for a circle.
  CircleSharedHandler generateCicleHandler({required CircleInfoModel circleInfo}) =>
      _sharedWatcher.generateCicleHandler(circleInfo: circleInfo);

  /// {@macro act_foundation.MixinWithLifeCycleDispose.disposeLifeCycle}
  @override
  Future<void> disposeLifeCycle() async {
    await _sharedWatcher.close();

    return super.disposeLifeCycle();
  }
}
