// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatListController)
const chatListControllerProvider = ChatListControllerProvider._();

final class ChatListControllerProvider
    extends $StreamNotifierProvider<ChatListController, List<ChatRoomModel>> {
  const ChatListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatListControllerHash();

  @$internal
  @override
  ChatListController create() => ChatListController();
}

String _$chatListControllerHash() =>
    r'59d9041c3578aefce252d387621dc2eacdaa829d';

abstract class _$ChatListController
    extends $StreamNotifier<List<ChatRoomModel>> {
  Stream<List<ChatRoomModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<ChatRoomModel>>, List<ChatRoomModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ChatRoomModel>>, List<ChatRoomModel>>,
              AsyncValue<List<ChatRoomModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ChatMessagesController)
const chatMessagesControllerProvider = ChatMessagesControllerFamily._();

final class ChatMessagesControllerProvider
    extends
        $StreamNotifierProvider<ChatMessagesController, List<MessageModel>> {
  const ChatMessagesControllerProvider._({
    required ChatMessagesControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesControllerHash();

  @override
  String toString() {
    return r'chatMessagesControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatMessagesController create() => ChatMessagesController();

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesControllerHash() =>
    r'58996d2de376b00cb4af887f99d8d939999c4948';

final class ChatMessagesControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatMessagesController,
          AsyncValue<List<MessageModel>>,
          List<MessageModel>,
          Stream<List<MessageModel>>,
          String
        > {
  const ChatMessagesControllerFamily._()
    : super(
        retry: null,
        name: r'chatMessagesControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChatMessagesControllerProvider call(String roomId) =>
      ChatMessagesControllerProvider._(argument: roomId, from: this);

  @override
  String toString() => r'chatMessagesControllerProvider';
}

abstract class _$ChatMessagesController
    extends $StreamNotifier<List<MessageModel>> {
  late final _$args = ref.$arg as String;
  String get roomId => _$args;

  Stream<List<MessageModel>> build(String roomId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref as $Ref<AsyncValue<List<MessageModel>>, List<MessageModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MessageModel>>, List<MessageModel>>,
              AsyncValue<List<MessageModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
