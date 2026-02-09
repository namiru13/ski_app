import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ski_app/core/router/router.dart';
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/auth/data/supabase_auth_repository.dart';
import 'package:ski_app/features/auth/data/mock_auth_repository.dart';

import 'package:ski_app/features/chat/data/chat_repository.dart';
import 'package:ski_app/features/chat/data/mock_chat_repository.dart';
import 'package:ski_app/features/chat/data/supabase_chat_repository.dart';
import 'package:ski_app/features/video_post/data/mock_video_repository.dart';
import 'package:ski_app/features/video_post/data/supabase_video_repository.dart';
import 'package:ski_app/features/video_post/data/video_repository.dart';

// Toggle this to switch between Mock and Supabase
const bool useMockAuth = false;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 環境変数の読み込み：--dart-defineが優先、なければ.envから読み込み
  String supabaseUrl = const String.fromEnvironment('SUPABASE_URL');
  String supabaseAnonKey = const String.fromEnvironment('SUPABASE_ANON_KEY');

  // --dart-defineが指定されていない場合は.envから読み込み（開発時）
  if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
    await dotenv.load(fileName: ".env");
    supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
    supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';
  }

  late final AuthRepository authRepository;
  late final ChatRepository chatRepository;
  late final VideoRepository videoRepository;

  if (useMockAuth) {
    authRepository = MockAuthRepository();
    chatRepository = MockChatRepository();
    videoRepository = MockVideoRepository();
  } else {
    // Supabase初期化（環境変数から取得）
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
    authRepository = SupabaseAuthRepository(Supabase.instance.client);
    chatRepository = SupabaseChatRepository(Supabase.instance.client);
    videoRepository = SupabaseVideoRepository(Supabase.instance.client);
  }

  runApp(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(authRepository),
        chatRepositoryProvider.overrideWithValue(chatRepository),
        videoRepositoryProvider.overrideWithValue(videoRepository),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Ski App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
