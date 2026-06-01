// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_life_cycle/act_life_cycle.dart';
import 'package:act_logger_manager/act_logger_manager.dart';

/// This manager is responsible for managing the circles of the application.
class CirclesManagerBuilder extends AbsLifeCycleFactory<CirclesManager> {
  /// Class constructor
  const CirclesManagerBuilder() : super(CirclesManager.new);

  /// {@macro act_life_cycle.AbsLifeCycleFactory.dependsOn}
  @override
  List<Type> dependsOn() => [LoggerManager];
}

/// This manager is responsible for managing the circles of the application.
class CirclesManager extends AbsWithLifeCycle {
  /// Logger category for this manager
  static const String _loggerCategory = "circles";

  /// This is the logs helper of the manager
  late final LogsHelper _logsHelper;

  /// Class constructor
  CirclesManager() : super();

  /// {@macro act_life_cycle.AbsWithLifeCycle.initLifeCycle}
  @override
  Future<void> initLifeCycle() async {
    await super.initLifeCycle();

    _logsHelper = LogsHelper(category: _loggerCategory);
  }
}
