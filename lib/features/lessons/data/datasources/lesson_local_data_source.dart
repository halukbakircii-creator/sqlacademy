import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:sqlacademy/features/lessons/data/models/lesson_model.dart';

/// Ders JSON dosyalarını `assets/lessons/tr/` klasöründen okur.
class LessonLocalDataSource {
  LessonLocalDataSource({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const String _basePath = 'assets/lessons/tr';

  Future<List<LessonModel>> loadLessons() async {
    final indexRaw = await _bundle.loadString('$_basePath/index.json');
    final files = (jsonDecode(indexRaw) as List<dynamic>).cast<String>();

    final lessons = <LessonModel>[];
    for (final file in files) {
      final raw = await _bundle.loadString('$_basePath/$file');
      lessons.add(
        LessonModel.fromJson(jsonDecode(raw) as Map<String, dynamic>),
      );
    }
    lessons.sort((a, b) => a.order.compareTo(b.order));
    return lessons;
  }
}
