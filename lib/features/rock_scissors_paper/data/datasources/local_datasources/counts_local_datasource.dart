import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/core/constants/storage_keys.dart';
import 'package:rock_scissors_paper_app/core/constants/typedef.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class CountsLocalDatasource {
  Future<void> saveFullScore(Score score) async {
    final prefs = await SharedPreferences.getInstance();
    JSON scoreMap = score.toJson();
    String rawJson = jsonEncode(scoreMap);
    await prefs.setString(StorageKeys.complexScore, rawJson);
  }

  Future<Score> loadFullStore() async {
    final prefs = await SharedPreferences.getInstance();
    String? rawJson = prefs.getString(StorageKeys.complexScore);
    if (rawJson == null) return Score(userCount: 0, botCount: 0);
    return Score.fromJson(jsonDecode(rawJson));
  }
}
