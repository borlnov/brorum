// SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>
//
// SPDX-License-Identifier: Apache-2.0

import 'package:act_dart_utility/act_dart_utility.dart';
import 'package:act_global_manager/act_global_manager.dart';
import 'package:brorum/models/ws_msgs/common/abs_seq_id_ws_msg.dart';
import 'package:brorum/types/network/error_code_type.dart';

/// This class represents the websocket message received by the client when an error occurs on the
/// server side after the client sent a message to the server.
class ErrorWsMsg extends AbsSeqIdWsMsg<ErrorWsMsg> {
  /// The key used to identify the source event id in the json representation of the message.
  static const String eventSrcIdKey = "eventSrcId";

  /// The key used to identify the error code in the json representation of the message.
  static const String errorCodeKey = "errorCode";

  /// The key used to identify the error message in the json representation of the message.
  static const String errorMessageKey = "errorMessage";

  /// The id of the event which caused the error.
  final int eventSrcId;

  /// The error code corresponding to the error.
  final ErrorCodeType errorCode;

  /// The error message corresponding to the error.
  final String errorMessage;

  /// Class constructor
  const ErrorWsMsg({
    required super.eventSeqId,
    required this.eventSrcId,
    required this.errorCode,
    required this.errorMessage,
  });

  /// {@macro AbsWsMsg.copyWith}
  @override
  ErrorWsMsg copyWith({
    int? eventSeqId,
    int? eventSrcId,
    ErrorCodeType? errorCode,
    String? errorMessage,
  }) => ErrorWsMsg(
    eventSeqId: eventSeqId ?? this.eventSeqId,
    eventSrcId: eventSrcId ?? this.eventSrcId,
    errorCode: errorCode ?? this.errorCode,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  /// {@macro AbsWsMsg.toJson}
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json[eventSrcIdKey] = eventSrcId;
    json[errorCodeKey] = errorCode.name;
    json[errorMessageKey] = errorMessage;
    return json;
  }

  /// Try to parse the message from a json map.
  ///
  /// If the json map is not valid, it returns null.
  static ErrorWsMsg? tryToParseFromJson(Map<String, dynamic> json) {
    final logger = appLogger();

    final eventSeqId = AbsSeqIdWsMsg.tryToParseEventSeqIdFromJson(json);
    final eventSrcId = JsonUtility.getNotNullOnePrimaryElement<int>(
      json: json,
      key: eventSrcIdKey,
      logger: logger,
    );
    final errorCode = JsonUtility.getNotNullOneElement<ErrorCodeType, String>(
      json: json,
      key: errorCodeKey,
      castValueFunc: ErrorCodeType.tryToParseFromStringValue,
      logger: logger,
    );
    final errorMessage = JsonUtility.getNotNullOnePrimaryElement<String>(
      json: json,
      key: errorMessageKey,
      logger: logger,
    );

    if (eventSeqId == null || eventSrcId == null || errorCode == null || errorMessage == null) {
      logger.w(
        "The json map doesn't contain the required fields to parse an ErrorWsMsg, or some fields "
        "have an invalid type, we can't parse it. json: $json",
      );
      return null;
    }

    return ErrorWsMsg(
      eventSeqId: eventSeqId,
      eventSrcId: eventSrcId,
      errorCode: errorCode,
      errorMessage: errorMessage,
    );
  }

  /// {@macro AbsWsMsg.props}
  @override
  List<Object?> get props => [...super.props, eventSrcId, errorCode, errorMessage];
}
