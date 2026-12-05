// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'dart:async';

import 'package:act_global_manager/act_global_manager.dart';
import 'package:act_websocket_server_manager/act_websocket_server_manager.dart';
import 'package:brorum/managers/circles/circles_manager.dart';
import 'package:brorum/models/ws_msgs/circle/circle_global_info_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/circle_join_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/circle_my_info_ws_msg.dart';
import 'package:brorum/models/ws_msgs/circle/circle_quit_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/error_ws_msg.dart';
import 'package:brorum/models/ws_msgs/common/sync_request_ws_msg.dart';
import 'package:brorum/models/ws_msgs/replica/replica_info_ws_msg.dart';
import 'package:brorum/types/network/circles_ws_event.dart';

/// This is the websocket channel service to represent a websocket connection with the backend for
/// the circles websocket
class BroWsChannelService extends AbsWsEventChannelService<CirclesWsEvent> {
  /// The stream controller to listen to the circle join events received from the client.
  final StreamController<CircleJoinWsMsg> _circleJoinController;

  /// The stream controller to listen to the circle quit events received from the client.
  final StreamController<CircleQuitWsMsg> _circleQuitController;

  /// The stream controller to listen to the sync request events received from the client.
  final StreamController<SyncRequestWsMsg> _syncRequestController;

  /// The stream of the circle join events received from the client.
  Stream<CircleJoinWsMsg> get circleJoinStream => _circleJoinController.stream;

  /// The stream of the circle quit events received from the client.
  Stream<CircleQuitWsMsg> get circleQuitStream => _circleQuitController.stream;

  /// The stream of the sync request events received from the client.
  Stream<SyncRequestWsMsg> get syncRequestStream => _syncRequestController.stream;

  /// Class constructor
  BroWsChannelService({
    required super.webSocket,
    required super.httpLoggingManager,
    required super.onClose,
  }) : _circleJoinController = StreamController<CircleJoinWsMsg>.broadcast(),
       _circleQuitController = StreamController<CircleQuitWsMsg>.broadcast(),
       _syncRequestController = StreamController<SyncRequestWsMsg>.broadcast(),
       super(eventsList: CirclesWsEvent.values) {
    registerEventCallback(
      CirclesWsEvent.circleJoin,
      (data) => _callbackForCircle(
        data: data,
        tryToParseFromJsonFunc: CircleJoinWsMsg.tryToParseFromJson,
        controller: _circleJoinController,
        extraCallbackOnSuccess: _manageCircleJoinEvent,
      ),
    );
    registerEventCallback(
      CirclesWsEvent.circleQuit,
      (data) => _callbackForCircle(
        data: data,
        tryToParseFromJsonFunc: CircleQuitWsMsg.tryToParseFromJson,
        controller: _circleQuitController,
      ),
    );
    registerEventCallback(
      CirclesWsEvent.syncRequest,
      (data) => _callbackForCircle(
        data: data,
        tryToParseFromJsonFunc: SyncRequestWsMsg.tryToParseFromJson,
        controller: _syncRequestController,
      ),
    );
  }

  /// Send a message to the client to update the information about the circle for the current
  /// member.
  Future<bool> sendCircleMyInfoEvent({required CircleMyInfoWsMsg circleMyInfo}) =>
      sendMessage(event: CirclesWsEvent.circleMyInfo, data: circleMyInfo.toJson());

  /// Send a message to the client to update the global information about the circle.
  Future<bool> sendCircleGlobalInfoEvent({required CircleGlobalInfoWsMsg circleGlobalInfo}) =>
      sendMessage(event: CirclesWsEvent.circleGlobalInfo, data: circleGlobalInfo.toJson());

  /// Send a message to the replica member to update the information about the events to replicate
  /// for backup safety.
  Future<bool> sendReplicaInfoEvent({required ReplicaInfoWsMsg replicaInfo}) =>
      sendMessage(event: CirclesWsEvent.replicaInfo, data: replicaInfo.toJson());

  /// Send a message to the client to notify an error that occurred on the server side after the
  /// client sent a message to the server.
  Future<bool> sendErrorEvent({required ErrorWsMsg error}) =>
      sendMessage(event: CirclesWsEvent.error, data: error.toJson());

  /// This is a helper function to parse the received message from the client and add it to the
  /// corresponding stream controller.
  Future<void> _callbackForCircle<M extends AbsWsMsg<M>>({
    // The message received can be string or binaries
    // ignore: avoid_annotating_with_dynamic
    required dynamic data,
    required M? Function(Map<String, dynamic> json) tryToParseFromJsonFunc,
    required StreamController<M> controller,
    Future<void> Function(M msg)? extraCallbackOnSuccess,
  }) async {
    if (data is! Map<String, dynamic>) {
      appLogger().w("The received data is not a json map, we can't parse it. data: $data");
      return;
    }

    final msg = tryToParseFromJsonFunc(data);
    if (msg == null) {
      // Each parser has it's own logging to explain why the parsing failed
      return;
    }

    await extraCallbackOnSuccess?.call(msg);

    controller.add(msg);
  }

  Future<void> _manageCircleJoinEvent(CircleJoinWsMsg message) async {
    final circleManager = globalGetIt().get<CirclesManager>();
  }

  /// {@macro act_foundation.MixinWithLifeCycleDispose.disposeLifeCycle}
  @override
  Future<void> disposeLifeCycle() async {
    await Future.wait([
      _circleJoinController.close(),
      _circleQuitController.close(),
      _syncRequestController.close(),
    ]);

    await super.disposeLifeCycle();
  }
}
