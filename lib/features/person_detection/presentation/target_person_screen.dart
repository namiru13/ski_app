import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:ski_app/features/person_detection/data/person_analysis_repository.dart';
import 'package:ski_app/features/person_detection/presentation/person_detail_screen.dart';

class TargetPersonScreen extends ConsumerStatefulWidget {
  const TargetPersonScreen({super.key});

  @override
  ConsumerState<TargetPersonScreen> createState() => _TargetPersonScreenState();
}

class _TargetPersonScreenState extends ConsumerState<TargetPersonScreen> {
  final ImagePicker _picker = ImagePicker();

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

  Future<void> _showAddPersonDialog() async {
    await _showAddPersonDialogWithImages('', []);
  }

  Future<void> _showAddPersonDialogWithImages(
    String initialName,
    List<File> initialImages,
  ) async {
    final nameController = TextEditingController(text: initialName);
    List<File> selectedImages = List.from(initialImages);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (builderContext, setDialogState) {
            return AlertDialog(
              title: const Text('人物を追加'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: '名前 / タグ',
                        hintText: '例: 田中さん, 背番号10',
                      ),
                      onChanged: (_) => setDialogState(() {}),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final currentName = nameController.text;
                        Navigator.of(dialogContext).pop();
                        final picked = await _picker.pickMultiImage();
                        final newImages = [...selectedImages];

                        if (picked.isNotEmpty) {
                          for (final p in picked) {
                            // 各画像をクロップ
                            final cropped = await _cropImage(File(p.path));
                            if (cropped != null) {
                              if (!newImages.any(
                                (f) => f.path == cropped.path,
                              )) {
                                newImages.add(cropped);
                              }
                            } else {
                              // キャンセルされた場合は元の画像を使うか、スキップするか。
                              // 「切り取り出来るようにしてください」= "Make it possible to crop".
                              // If user cancels crop, usually they want to cancel adding that image
                              // or use original. Let's assume they might skip it.
                              // But typically, if they pick an image, they want it.
                              // If crop is cancelled, maybe we just use original? Or assume explicit cancel?
                              // Let's use original if crop is cancelled, OR (safer) ask or just skip.
                              // However, standard flow: Pick -> Crop -> Result. If Crop cancelled -> Result is null?
                              // ImageCropper returns null on cancel.
                              // Let's just use the original if crop is cancelled? No, that defeats the purpose if they wanted to crop.
                              // But "Make it possible" implies optionality?
                              // The prompt says "When adding... enable cropping".
                              // If I force crop UI, and they cancel, maybe they decided not to add.
                              // Let's Skip if cancelled.
                            }
                          }
                        }

                        if (mounted) {
                          _showAddPersonDialogWithImages(
                            currentName,
                            newImages,
                          );
                        }
                      },
                      icon: const Icon(Icons.photo_library),
                      label: Text('画像を選択 (${selectedImages.length}枚)'),
                    ),
                    if (selectedImages.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 60,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: selectedImages.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, index) {
                            return Image.file(
                              selectedImages[index],
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('キャンセル'),
                ),
                ElevatedButton(
                  onPressed:
                      (nameController.text.isNotEmpty &&
                          selectedImages.isNotEmpty)
                      ? () async {
                          Navigator.of(dialogContext).pop();
                          await Future.delayed(
                            const Duration(milliseconds: 300),
                          );
                          if (mounted) {
                            await ref
                                .read(personAnalysisRepositoryProvider.notifier)
                                .registerPerson(
                                  nameController.text,
                                  selectedImages,
                                );
                          }
                        }
                      : null,
                  child: const Text('登録'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(personAnalysisRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('対象人物設定')),
      body: state.persons.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('登録された人物がいません'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _showAddPersonDialog,
                    child: const Text('人物を追加'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: state.persons.length,
              itemBuilder: (context, index) {
                final person = state.persons[index];
                return Dismissible(
                  key: Key(person.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    return await showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('人物を削除'),
                        content: Text(
                          '${person.name} を削除してもよろしいですか？\n関連する分析データも削除されます。',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('キャンセル'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text(
                              '削除',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  onDismissed: (direction) {
                    ref
                        .read(personAnalysisRepositoryProvider.notifier)
                        .deletePerson(person.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${person.name} を削除しました')),
                    );
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: person.imagePaths.isNotEmpty
                          ? FileImage(File(person.imagePaths.first))
                          : null,
                      child: person.imagePaths.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    title: Text(person.name),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PersonDetailScreen(person: person),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPersonDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
