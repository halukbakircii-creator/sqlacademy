import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:sqlacademy/features/quiz/data/models/quiz_model.dart';

/// Quiz JSON dosyalarını `assets/quizzes/tr/` klasöründen okur.
class QuizLocalDataSource {
  QuizLocalDataSource({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const String _basePath = 'assets/quizzes/tr';

  Future<List<QuizModel>> loadQuizzes() async {
    final indexRaw = await _bundle.loadString('$_basePath/index.json');
    final files = (jsonDecode(indexRaw) as List<dynamic>).cast<String>();

    final quizzes = <QuizModel>[];
    for (final file in files) {
      final raw = await _bundle.loadString('$_basePath/$file');
      quizzes.add(QuizModel.fromJson(jsonDecode(raw) as Map<String, dynamic>));
    }
    return quizzes;
  }
}
