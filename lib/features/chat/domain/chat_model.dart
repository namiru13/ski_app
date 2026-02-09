import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_model.freezed.dart';
part 'chat_model.g.dart';

@freezed
sealed class ChatRoomModel with _$ChatRoomModel {
  const factory ChatRoomModel({
    required String id,
    required List<String> memberIds,
    String? lastMessage,
    required DateTime lastMessageAt,
  }) = _ChatRoomModel;

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomModelFromJson(json);
}

@freezed
sealed class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String senderId,
    required String content,
    required DateTime createdAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
