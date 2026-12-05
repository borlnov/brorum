// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:act_life_cycle/act_life_cycle.dart';
import 'package:act_logger_manager/act_logger_manager.dart';
import 'package:brorum/managers/bro_config_manager.dart';
import 'package:brorum/managers/circles/circle_server_instance_service.dart';
import 'package:brorum/managers/circles/network/circles_network_manager.dart';
import 'package:brorum/models/circles_config.dart';
import 'package:brorum/models/network/circle_info_model.dart';
import 'package:mutex/mutex.dart';
import 'package:uuid/uuid.dart';

/// This manager is responsible for managing the circles of the application.
class CirclesManagerBuilder extends AbsLifeCycleFactory<CirclesManager> {
  /// Class constructor
  const CirclesManagerBuilder() : super(CirclesManager.new);

  /// {@macro act_life_cycle.AbsLifeCycleFactory.dependsOn}
  @override
  List<Type> dependsOn() => [LoggerManager, BroConfigManager, CirclesNetworkManager];
}

/// This manager is responsible for managing the circles of the application.
class CirclesManager extends AbsWithLifeCycle {
  /// Logger category for this manager
  static const String _loggerCategory = "circles";

  /// This is the logs helper of the manager
  late final LogsHelper _logsHelper;

  /// This is the network manager of the circles, used to manage the network of the circles.
  late final CirclesNetworkManager _circlesNetworkManager;

  late final CirclesConfig _circlesConfig;

  /// This is the map of the server instances of the circles, indexed by their uuid.
  final Map<String, CircleServerInstanceService> _circlesServerInstances;

  /// This mutex is used to protect the access to the circles server instances map, to avoid
  /// parallel modification of it.
  final Mutex _circleManagementMutex;

  /// Class constructor
  CirclesManager() : _circlesServerInstances = {}, _circleManagementMutex = Mutex(), super();

  /// {@macro act_life_cycle.AbsWithLifeCycle.initLifeCycle}
  @override
  Future<void> initLifeCycle() async {
    await super.initLifeCycle();

    _circlesNetworkManager = globalGetIt().get<CirclesNetworkManager>();

    _logsHelper = LogsHelper(category: _loggerCategory);

    _circlesConfig = globalGetIt().get<BroConfigManager>().circlesConfig.load();
  }

  /// This method is used to create a new circle.
  ///
  /// It returns the server instance of the circle if it was created successfully, or null if there
  /// was an error during the creation of the circle.
  Future<CircleServerInstanceService?> createNewCircle() =>
      _circleManagementMutex.protect(() async {
        final circleUuid = const Uuid().v1();
        final token = CryptoUtility.getRandomString(
          _circlesConfig.tokenConfig.size,
          addSpecialChars: _circlesConfig.tokenConfig.addSpecialChars,
        );

        final handler = _circlesNetworkManager.generateCicleHandler(
          circleInfo: CircleInfoModel(uuid: circleUuid, token: token),
        );

        final isServerRunning = await _circlesNetworkManager.isServerRunning();
        if (!isServerRunning) {
          appLogger().i(
            "We need to start the server to create a new circle, but the creation has failed.",
          );
          await handler.close();
          return null;
        }

        final serverInstance = CircleServerInstanceService(handler: handler);
        await serverInstance.initLifeCycle();
        _circlesServerInstances[circleUuid] = serverInstance;
        return serverInstance;
      });

  /// {@macro act_foundation.MixinWithLifeCycleDispose.disposeLifeCycle}
  @override
  Future<void> disposeLifeCycle() async {
    await Future.wait(
      _circlesServerInstances.values.map((instance) => instance.disposeLifeCycle()),
    );

    await super.disposeLifeCycle();
  }
}
