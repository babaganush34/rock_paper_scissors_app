import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';

extension WinConditionBoldTextExtension on RoundOutcome {
  TextStyle get message {
    return TextStyle(fontWeight: FontWeight.bold);
  }
}
