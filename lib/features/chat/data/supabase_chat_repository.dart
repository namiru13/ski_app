import 'package:ski_app/features/chat/data/chat_repository.dart';
import 'package:ski_app/features/chat/domain/chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// SupabaseChatRepositoryはChatRepositoryのSupabase実装です
// リアルタイムチャット機能を提供します
class SupabaseChatRepository implements ChatRepository {
  // コンストラクタ
  SupabaseChatRepository(this._supabase);

  // フィールド
  final SupabaseClient _supabase;

  @override
  Stream<List<ChatRoomModel>> getChatRooms(String userId) {
    return _supabase
        .from('chat_rooms')
        .stream(primaryKey: ['id'])
        .order('last_message_at', ascending: false)
        .map((maps) => maps.map(ChatRoomModel.fromJson).toList());
  }

  @override
  Stream<List<MessageModel>> getMessages(String roomId) {
    return _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at', ascending: false)
        .map((maps) => maps.map(MessageModel.fromJson).toList());
  }

  @override
  Future<void> sendMessage({
    required String roomId,
    required String senderId,
    required String content,
  }) async {
    await _supabase.from('messages').insert({
      'room_id': roomId,
      'sender_id': senderId,
      'content': content,
    });
  }

  @override
  Future<String> createRoom({
    required String currentUserId,
    required String otherUserId,
  }) async {
    // This is a simplified implementation.
    // In a real app, you'd check if a room already exists between these two users.
    // For now, we'll just create a new room.

    final roomResponse = await _supabase
        .from('chat_rooms')
        .insert({
          'member_ids': [currentUserId, otherUserId],
          'last_message': 'Room created',
          'last_message_at': DateTime.now().toIso8601String(),
        })
        .select()
        .single();

    return roomResponse['id'] as String;
  }
}
