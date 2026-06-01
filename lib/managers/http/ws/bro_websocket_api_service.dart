// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_http_logging_manager/act_http_logging_manager.dart';
import 'package:act_websocket_server_manager/act_websocket_server_manager.dart';
import 'package:brorum/managers/http/ws/bro_ws_channel_service.dart';
import 'package:brorum/types/network/circles_ws_event.dart';

/// This is a stub implementation of the [AbsWebsocketApiService] for backend communication
class BroWebsocketApiService extends AbsWebsocketApiService<BroWsChannelService>
    with MixinWsEventApiService<CirclesWsEvent, BroWsChannelService> {
  /// Class constructor
  BroWebsocketApiService({
    required super.httpLoggingManager,
    required super.config,
    super.serviceRelativePath,
  });

  /// {@macro act_websocket_server_manager.AbsWebsocketService.createChannelService}
  @override
  Future<BroWsChannelService> createChannelService({
    required HttpLoggingManager httpLoggingManager,
    required WebSocketChannel channel,
    required String? subProtocol,
    required void Function(String clientUuid) onClose,
  }) async => BroWsChannelService(
    httpLoggingManager: httpLoggingManager,
    webSocket: channel,
    onClose: onClose,
  );
}
