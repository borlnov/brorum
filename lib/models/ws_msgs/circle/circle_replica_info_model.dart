// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_ws_msg.dart';

/// This class represents the information about the replica member of a circle.
class CircleReplicaInfoModel extends AbsWsMsg<CircleReplicaInfoModel> {
  /// The key used to identify the replica uuid in the json representation of the message.
  static const String replicaUuidKey = "replicaUuid";

  /// The port of the http server of the replica member.
  static const String replicaServerPortKey = "replicaServerPort";

  /// The ip of the replica member.
  static const String replicaIpKey = "replicaIp";

  /// The uuid of the member which is the replica.
  final String replicaUuid;

  /// The port of the http server of the replica member.
  final int replicaServerPort;

  /// The ip of the replica member.
  final String replicaIp;

  /// Class constructor
  const CircleReplicaInfoModel({
    required this.replicaUuid,
    required this.replicaServerPort,
    required this.replicaIp,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  CircleReplicaInfoModel copyWith({
    String? replicaUuid,
    int? replicaServerPort,
    String? replicaIp,
  }) => CircleReplicaInfoModel(
    replicaUuid: replicaUuid ?? this.replicaUuid,
    replicaServerPort: replicaServerPort ?? this.replicaServerPort,
    replicaIp: replicaIp ?? this.replicaIp,
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[replicaUuidKey] = replicaUuid;
    json[replicaServerPortKey] = replicaServerPort;
    json[replicaIpKey] = replicaIp;
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static CircleReplicaInfoModel? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final replicaUuid = JsonUtility.getNotNullOnePrimaryElement<String>(
      json: json,
      key: replicaUuidKey,
      logger: logger,
    );
    final replicaServerPort = JsonUtility.getNotNullOnePrimaryElement<int>(
      json: json,
      key: replicaServerPortKey,
      logger: logger,
    );
    final replicaIp = JsonUtility.getNotNullOnePrimaryElement<String>(
      json: json,
      key: replicaIpKey,
      logger: logger,
    );

    if (replicaUuid == null || replicaServerPort == null || replicaIp == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse a CircleReplicaInfoModel, or "
        "some fields have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return CircleReplicaInfoModel(
      replicaUuid: replicaUuid,
      replicaServerPort: replicaServerPort,
      replicaIp: replicaIp,
    );
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, replicaUuid, replicaServerPort, replicaIp];
}
