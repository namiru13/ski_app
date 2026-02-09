import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ski_app/features/chat/presentation/chat_controller.dart';
import 'package:intl/intl.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatListAsync = ref.watch(chatListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: chatListAsync.when(
        data: (rooms) {
          if (rooms.isEmpty) {
            return const Center(child: Text('No messages yet'));
          }
          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (context, index) {
              final room = rooms[index];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text('Chat ${room.id.substring(0, 5)}...'),
                subtitle: Text(room.lastMessage ?? 'No messages'),
                trailing: Text(
                  DateFormat('MM/dd HH:mm').format(room.lastMessageAt),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                onTap: () => context.push('/chat/${room.id}'),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Mock creation for now
          // In real app, show user selection dialog
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Select a user to chat (Not implemented)'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
