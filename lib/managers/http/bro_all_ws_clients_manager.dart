// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_life_cycle/act_life_cycle.dart';
import 'package:act_logger_manager/act_logger_manager.dart';

/// Builds the [BroAllWsClientsManager]
class BroAllWsClientsBuilder extends AbsLifeCycleFactory<BroAllWsClientsManager> {
  /// Class constructor
  const BroAllWsClientsBuilder() : super(BroAllWsClientsManager.new);

  /// {@macro act_life_cycle.AbsLifeCycleFactory.dependsOn}
  @override
  List<Type> dependsOn() => [LoggerManager];
}

/// This manager is responsible for managing all the websocket clients of the application.
class BroAllWsClientsManager extends AbsWithLifeCycle {}
