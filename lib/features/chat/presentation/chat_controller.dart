import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/chat/data/chat_repository.dart';
import 'package:ski_app/features/chat/domain/chat_model.dart';

part 'chat_controller.g.dart';

@riverpod
class ChatListController extends _$ChatListController {
  @override
  Stream<List<ChatRoomModel>> build() {
    final user = ref.watch(authRepositoryProvider).currentUser;
    if (user == null) return const Stream.empty();
    return ref.read(chatRepositoryProvider).getChatRooms(user.id);
  }

  Future<String> createRoom(String otherUserId) async {
    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null) throw Exception('User not logged in');
    return ref
        .read(chatRepositoryProvider)
        .createRoom(currentUserId: user.id, otherUserId: otherUserId);
  }
}

@riverpod
class ChatMessagesController extends _$ChatMessagesController {
  @override
  Stream<List<MessageModel>> build(String roomId) {
    return ref.read(chatRepositoryProvider).getMessages(roomId);
  }

  Future<void> sendMessage(String content) async {
    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null) return;

    await ref
        .read(chatRepositoryProvider)
        .sendMessage(roomId: roomId, senderId: user.id, content: content);
  }
}
