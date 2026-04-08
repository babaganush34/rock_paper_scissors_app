import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';

extension WinConditionColorExtension on RoundOutcome {
  Color get color {
    if (this == RoundOutcome.userWon) return Colors.green;
    if (this == RoundOutcome.botWon) return Colors.red;
    return Colors.black;
  }
}
