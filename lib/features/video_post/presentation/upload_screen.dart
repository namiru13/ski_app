import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/video_post/presentation/video_controller.dart';
import 'package:video_player/video_player.dart';

class UploadScreen extends ConsumerStatefulWidget {
  const UploadScreen({super.key});

  @override
  ConsumerState<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends ConsumerState<UploadScreen> {
  File? _videoFile;
  VideoPlayerController? _videoPlayerController;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _picker = ImagePicker();
  bool _isPickingVideo = false;

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    if (_isPickingVideo) return;
    _isPickingVideo = true;

    try {
      final pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
      if (pickedFile == null) return;

      final file = File(pickedFile.path);
      // 新しいコントローラーを作成（まだ代入しない）
      final newController = VideoPlayerController.file(file);

      try {
        // 初期化を待機
        await newController.initialize();

        // 非同期処理後にウィジェットが破棄されていないか確認
        if (!mounted) {
          await newController.dispose();
          return;
        }

        // 既存のコントローラーがあれば破棄
        final oldController = _videoPlayerController;
        if (oldController != null) {
          await oldController.dispose();
        }

        // 状態を更新
        setState(() {
          _videoPlayerController = newController;
          _videoFile = file;
        });

        await newController.play();
      } catch (e) {
        // エラー処理
        await newController.dispose();
        debugPrint('Error initializing video: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Video initialization failed: $e')),
          );
        }
      }
    } finally {
      _isPickingVideo = false;
    }
  }

  void _upload() {
    if (_videoFile == null || _titleController.text.isEmpty) return;

    final user = ref.read(authRepositoryProvider).currentUser;
    if (user == null) return;

    ref
        .read(videoUploadControllerProvider.notifier)
        .uploadVideo(
          videoFile: _videoFile!,
          userId: user.id,
          title: _titleController.text,
          description: _descriptionController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(videoUploadControllerProvider);

    ref.listen(videoUploadControllerProvider, (previous, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error.toString())));
      } else if (!next.isLoading && !next.hasError) {
        // Success
        context.pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Upload successful!')));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Upload Video')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickVideo,
              child: Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: _videoFile == null
                    ? const Icon(Icons.add_a_photo, size: 50)
                    : AspectRatio(
                        aspectRatio: _videoPlayerController!.value.aspectRatio,
                        child: VideoPlayer(_videoPlayerController!),
                      ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            if (state.isLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton(onPressed: _upload, child: const Text('Upload')),
          ],
        ),
      ),
    );
  }
}
