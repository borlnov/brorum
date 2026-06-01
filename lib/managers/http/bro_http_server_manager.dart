// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_global_manager/act_global_manager.dart';
import 'package:act_http_logging_manager/act_http_logging_manager.dart';
import 'package:act_http_server_manager/act_http_server_manager.dart';
import 'package:brorum/managers/bro_config_manager.dart';
import 'package:brorum/managers/http/ws/bro_websocket_api_service.dart';

/// This is the builder of the [BroHttpServerManager]
class BroHttpServerBuilder extends AbsHttpServerBuilder<BroHttpServerManager> {
  /// Class constructor
  const BroHttpServerBuilder() : super(BroHttpServerManager.new);
}

/// This manager is responsible for managing the http server of the application.
class BroHttpServerManager extends AbsHttpServerManager with MixinFromConfigHttpServerManager {
  /// The relative path of the websocket api service
  static const String _wsRelativePath = "ws/v1";

  /// The websocket api service of the http server manager
  late final BroWebsocketApiService _wsApiService;

  /// Getter for the websocket api service
  BroWebsocketApiService get wsApiService => _wsApiService;

  /// {@macro act_http_server_manager.MixinFromConfigHttpServerManager.configGetter}
  @override
  MixinHttpServerConfig Function() get configGetter => globalGetIt().get<BroConfigManager>;

  /// Class constructor
  BroHttpServerManager() : super(startServerOnInit: false);

  /// {@macro act_http_server_manager.HttpServerManager.getApiServices}
  @override
  Future<List<AbsApiService>> getApiServices({
    required HttpServerConfig config,
    required HttpLoggingManager httpLoggingManager,
  }) async {
    _wsApiService = BroWebsocketApiService(
      httpLoggingManager: httpLoggingManager,
      config: config,
      serviceRelativePath: _wsRelativePath,
    );

    return [_wsApiService];
  }
}
