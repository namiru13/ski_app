import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/chat/domain/chat_model.dart';

part 'chat_repository.g.dart';

@Riverpod(keepAlive: true)
ChatRepository chatRepository(Ref ref) {
  throw UnimplementedError('chatRepositoryProvider must be overridden');
}

abstract class ChatRepository {
  Stream<List<ChatRoomModel>> getChatRooms(String userId);

  Stream<List<MessageModel>> getMessages(String roomId);

  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String content,
  });

  Future<String> createRoom({
    required String currentUserId,
    required String otherUserId,
  });
}
