import 'dart:async';

import 'package:ski_app/features/chat/data/chat_repository.dart';
import 'package:ski_app/features/chat/domain/chat_model.dart';
import 'package:uuid/uuid.dart';

// MockChatRepositoryはChatRepositoryのモック実装です
// テスト用にインメモリでメッセージを管理します
class MockChatRepository implements ChatRepository {
  // コンストラクタ
  MockChatRepository() {
    // Add some initial mock messages
    _messages.addAll([
      MessageModel(
        id: const Uuid().v4(),
        senderId: 'user1',
        content: 'Hello everyone!',
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      MessageModel(
        id: const Uuid().v4(),
        senderId: 'user2',
        content: 'Hi there! Welcome to the ski chat.',
        createdAt: DateTime.now().subtract(const Duration(minutes: 4)),
      ),
    ]);
    _messageController.add(_messages);

    // Add some initial mock chat rooms
    _chatRooms.addAll([
      ChatRoomModel(
        id: 'room1',
        memberIds: ['user1', 'user2'],
        lastMessage: 'Hi there! Welcome to the ski chat.',
        lastMessageAt: DateTime.now().subtract(const Duration(minutes: 4)),
      ),
    ]);
    _chatRoomController.add(_chatRooms);
  }

  // フィールド
  final _messages = <MessageModel>[];
  final _messageController = StreamController<List<MessageModel>>.broadcast();

  final _chatRooms = <ChatRoomModel>[];
  final _chatRoomController = StreamController<List<ChatRoomModel>>.broadcast();

  @override
  Stream<List<ChatRoomModel>> getChatRooms(String userId) {
    return _chatRoomController.stream;
  }

  @override
  Stream<List<MessageModel>> getMessages(String roomId) {
    return _messageController.stream;
  }

  @override
  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String content,
  }) async {
    final newMessage = MessageModel(
      id: const Uuid().v4(),
      senderId: senderId,
      content: content,
      createdAt: DateTime.now(),
    );
    _messages.add(newMessage);
    _messageController.add(_messages);
  }

  @override
  Future<String> createRoom({
    required String currentUserId,
    required String otherUserId,
  }) async {
    final roomId = const Uuid().v4();
    final newRoom = ChatRoomModel(
      id: roomId,
      memberIds: [currentUserId, otherUserId],
      lastMessage: 'Room created',
      lastMessageAt: DateTime.now(),
    );
    _chatRooms.add(newRoom);
    _chatRoomController.add(_chatRooms);
    return roomId;
  }
}
