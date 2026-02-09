import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ski_app/features/person_detection/data/person_analysis_repository.dart';

import 'package:ski_app/features/person_detection/presentation/target_person_screen.dart';

/// 人物分析画面
class PersonAnalysisScreen extends ConsumerStatefulWidget {
  const PersonAnalysisScreen({super.key});

  @override
  ConsumerState<PersonAnalysisScreen> createState() =>
      _PersonAnalysisScreenState();
}

class _PersonAnalysisScreenState extends ConsumerState<PersonAnalysisScreen> {
  final ImagePicker _picker = ImagePicker();
  List<File> _targetVideos = [];
  bool _isPicking = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(personAnalysisRepositoryProvider.notifier).initialize();
    });
  }

  /// 分析対象動画を選択（複数可）
  // ImagePickerのpickVideoは単一選択のみなので、ループするか、あるいはfile_pickerを使うか。
  // 仕様変更で複数選択にしたいが、image_pickerはpickMultipleMediaがあるが、画像と動画が混ざる。
  // ここではシンプルに「追加」式にする。
  Future<void> _addTargetVideo() async {
    if (_isPicking) return;
    _isPicking = true;

    try {
      final pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          // 重複チェック
          if (!_targetVideos.any((f) => f.path == pickedFile.path)) {
            _targetVideos.add(File(pickedFile.path));
          }
        });
      }
    } finally {
      _isPicking = false;
    }
  }

  void _removeTargetVideo(File file) {
    setState(() {
      _targetVideos.removeWhere((f) => f.path == file.path);
    });
  }

  /// 分析を実行
  Future<void> _analyze() async {
    if (_targetVideos.isEmpty) return;

    await ref
        .read(personAnalysisRepositoryProvider.notifier)
        .analyzeVideos(_targetVideos);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(personAnalysisRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('人物分析・検索')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // エラー表示
            if (state.error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  state.error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            // プログレス
            if (state.isProcessing) ...[
              const Text('処理中...', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              LinearProgressIndicator(value: state.progress),
              const SizedBox(height: 16),
            ],

            // 1. 登録人物リスト (管理画面へ遷移)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '1. 検索対象の人物',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TargetPersonScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.people),
                  label: const Text('対象人物の設定'),
                ),
              ],
            ),
            if (state.persons.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  '検索したい人物を登録してください',
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '現在の登録人数: ${state.persons.length}人',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

            // (以前のListViewなどは削除)
            const Divider(height: 32),

            // 2. 動画選択
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '2. 分析する動画',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: state.isProcessing ? null : _addTargetVideo,
                  icon: const Icon(Icons.video_library),
                  label: const Text('動画を追加'),
                ),
              ],
            ),
            if (_targetVideos.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  '分析したい動画を選択してください',
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              )
            else
              Column(
                children: _targetVideos.map((file) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.videocam),
                      title: Text(file.path.split('/').last),
                      trailing: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: state.isProcessing
                            ? null
                            : () => _removeTargetVideo(file),
                      ),
                    ),
                  );
                }).toList(),
              ),

            const SizedBox(height: 16),

            // 分析ボタン
            ElevatedButton.icon(
              onPressed:
                  (state.persons.isNotEmpty &&
                      _targetVideos.isNotEmpty &&
                      !state.isProcessing)
                  ? _analyze
                  : null,
              icon: const Icon(Icons.search),
              label: const Text('分析開始'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
              ),
            ),

            const Divider(height: 32),

            // 3. 結果
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '3. 分析結果',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (state.results.isNotEmpty)
                  TextButton(
                    onPressed: state.isProcessing
                        ? null
                        : () {
                            ref
                                .read(personAnalysisRepositoryProvider.notifier)
                                .clearResults();
                          },
                    child: const Text('結果をクリア'),
                  ),
              ],
            ),

            if (state.results.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text('結果はここに表示されます'),
              ),

            // 結果を人物ごとにグルーピングして表示
            ...state.persons.map((person) {
              final results = state.results
                  .where((r) => r.personId == person.id)
                  .toList();

              // Sort by timestamp
              results.sort((a, b) => a.timestampMs.compareTo(b.timestampMs));

              if (results.isEmpty) return const SizedBox.shrink();

              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundImage: person.imagePaths.isNotEmpty
                        ? FileImage(File(person.imagePaths.first))
                        : null,
                  ),
                  title: Text('${person.name} (${results.length}検出)'),
                  children: [
                    SizedBox(
                      height: 120,
                      child: ListView.separated(
                        padding: const EdgeInsets.all(8),
                        scrollDirection: Axis.horizontal,
                        itemCount: results.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final result = results[index];
                          final timeStr =
                              '${(result.timestampMs / 1000 / 60).floor()}:${(result.timestampMs / 1000 % 60).floor().toString().padLeft(2, '0')}';
                          final confidenceStr =
                              '${(result.similarity * 100).toStringAsFixed(1)}%';

                          return Column(
                            children: [
                              Expanded(
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child: result.thumbnailPath != null
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.file(
                                            File(result.thumbnailPath!),
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                      : Container(color: Colors.grey),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$timeStr ($confidenceStr)',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
