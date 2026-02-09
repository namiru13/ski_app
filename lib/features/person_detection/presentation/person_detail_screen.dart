import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ski_app/features/person_detection/data/person_analysis_repository.dart';
import 'package:ski_app/features/person_detection/domain/person_entity.dart';
import 'package:video_player/video_player.dart';

class PersonDetailScreen extends ConsumerStatefulWidget {
  final RegisteredPerson person;

  const PersonDetailScreen({super.key, required this.person});

  @override
  ConsumerState<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends ConsumerState<PersonDetailScreen> {
  // ... (existing helper methods in class if any, or just helper methods)

  Future<File?> _cropImage(File imageFile) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: '画像を切り取り',
          toolbarColor: Colors.deepOrange,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: '画像を切り取り'),
      ],
    );
    if (croppedFile != null) {
      return File(croppedFile.path);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // ... (existing build method content until _buildPhotoSection call) ...
    final state = ref.watch(personAnalysisRepositoryProvider);
    final person = widget.person;

    // 最新の人物情報を取得（更新されている可能性があるため）
    final currentPerson = state.persons.firstWhere(
      (p) => p.id == person.id,
      orElse: () => person,
    );

    // この人物が検出された分析結果をフィルタリング
    final taggedResults = state.results
        .where((r) => r.personId == person.id)
        .toList();

    // 動画ごとにグループ化
    final uniqueVideos = <String, List<AnalysisResultEntity>>{};
    for (final res in taggedResults) {
      if (!uniqueVideos.containsKey(res.videoPath)) {
        uniqueVideos[res.videoPath] = [];
      }
      uniqueVideos[res.videoPath]!.add(res);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(currentPerson.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: 名前変更機能など
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. 登録写真セクション
            _buildPhotoSection(context, currentPerson),

            const Divider(height: 32),

            // ... (rest of the body) ...
            // 2. タグ付けされた動画セクション
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                '検出された動画 (${uniqueVideos.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 8),

            if (uniqueVideos.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Text('まだ検出された動画はありません'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: uniqueVideos.length,
                itemBuilder: (context, index) {
                  final videoPath = uniqueVideos.keys.elementAt(index);
                  final results = uniqueVideos[videoPath]!;
                  final file = File(videoPath);

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.movie, size: 40),
                      title: Text(file.uri.pathSegments.last),
                      subtitle: Text('検出回数: ${results.length}回'),
                      onTap: () {
                        _playVideo(context, file);
                      },
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.share),
                            onPressed: () => _shareVideo(context, file),
                          ),
                          const Icon(Icons.play_circle_fill),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPhotoDialog(currentPerson),
        icon: const Icon(Icons.add_a_photo),
        label: const Text('写真を追加'),
      ),
    );
  }

  Widget _buildPhotoSection(BuildContext context, RegisteredPerson person) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text('登録写真', style: Theme.of(context).textTheme.titleMedium),
        ),
        SizedBox(
          height: 120,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: person.imagePaths.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final path = person.imagePaths[index];
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(path),
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => _confirmDeletePhoto(context, person, path),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _confirmDeletePhoto(
    BuildContext context,
    RegisteredPerson person,
    String path,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('写真を削除'),
          content: const Text('この写真を削除してもよろしいですか？\n削除すると特徴量は再計算されます。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('キャンセル'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('削除', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      await ref
          .read(personAnalysisRepositoryProvider.notifier)
          .deletePhotoFromPerson(person.id, path);
    }
  }

  final ImagePicker _picker = ImagePicker();

  Future<void> _showAddPhotoDialog(RegisteredPerson person) async {
    try {
      final picked = await _picker.pickMultiImage();
      if (picked.isEmpty) return;

      final files = <File>[];

      for (final p in picked) {
        final cropped = await _cropImage(File(p.path));
        if (cropped != null) {
          files.add(cropped);
        }
      }

      if (files.isEmpty) return;

      if (mounted) {
        await ref
            .read(personAnalysisRepositoryProvider.notifier)
            .addPhotosToPerson(person.id, files);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('${files.length}枚の写真を追加しました')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('エラーが発生しました: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _playVideo(BuildContext context, File file) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(videoFile: file),
      ),
    );
  }

  Future<void> _shareVideo(BuildContext context, File file) async {
    try {
      if (!await file.exists()) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('動画ファイルが見つかりません')));
        return;
      }

      final xFile = XFile(file.path);
      await Share.shareXFiles([xFile], text: '検出された動画を共有');
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('共有エラー: $e')));
    }
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final File videoFile;

  const VideoPlayerScreen({super.key, required this.videoFile});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    _videoPlayerController = VideoPlayerController.file(widget.videoFile);
    await _videoPlayerController.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: true,
      looping: false,
    );
    setState(() {});
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('動画プレビュー')),
      body: Center(
        child:
            _chewieController != null &&
                _chewieController!.videoPlayerController.value.isInitialized
            ? Chewie(controller: _chewieController!)
            : const CircularProgressIndicator(),
      ),
    );
  }
}
