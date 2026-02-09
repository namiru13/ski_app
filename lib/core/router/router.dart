import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/auth/presentation/login_screen.dart';
import 'package:ski_app/features/chat/presentation/chat_list_screen.dart';
import 'package:ski_app/features/chat/presentation/chat_screen.dart';
import 'package:ski_app/features/video_post/presentation/feed_screen.dart';
import 'package:ski_app/features/video_post/presentation/upload_screen.dart';
import 'package:ski_app/features/person_detection/presentation/person_analysis_screen.dart';

part 'router.g.dart';

/// Auth状態の変更を監視し、GoRouterに通知するためのクラス
/// ChangeNotifierを継承することで、auth状態が変更されたときに
/// GoRouterが自動的に再評価されるようになります
class _AuthStateNotifier extends ChangeNotifier {
  _AuthStateNotifier(this._authRepository) {
    // authStateChangesストリームを監視し、変更があったらnotifyListeners()を呼ぶ
    _authRepository.authStateChanges().listen((_) {
      notifyListeners();
    });
  }

  final AuthRepository _authRepository;
}

@riverpod
GoRouter router(Ref ref) {
  final authRepository = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: _AuthStateNotifier(authRepository),
    redirect: (context, state) {
      // 現在のユーザー状態を同期的に取得
      final user = authRepository.currentUser;
      final isLoggedIn = user != null;
      final isLoggingIn = state.uri.toString() == '/login';
      final isRegistering = state.uri.toString() == '/register';

      // ログインしていない場合はログイン画面へ
      if (!isLoggedIn && !isLoggingIn && !isRegistering) {
        return '/login';
      }

      // ログイン済みの場合はホーム画面へ
      if (isLoggedIn &&
          (isLoggingIn || isRegistering || state.uri.toString() == '/')) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const FeedScreen()),
      GoRoute(
        path: '/chat',
        builder: (context, state) => const ChatListScreen(),
      ),
      GoRoute(
        path: '/chat/:roomId',
        builder: (context, state) {
          final roomId = state.pathParameters['roomId']!;
          return ChatScreen(roomId: roomId);
        },
      ),
      GoRoute(
        path: '/upload',
        builder: (context, state) => const UploadScreen(),
      ),
      GoRoute(
        path: '/person-analysis',
        builder: (context, state) => const PersonAnalysisScreen(),
      ),
    ],
  );
}
