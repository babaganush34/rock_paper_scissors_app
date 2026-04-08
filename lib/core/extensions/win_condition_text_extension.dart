import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';

extension WinConditionTextExtension on RoundOutcome {
  String get interpret {
    switch (this) {
      case RoundOutcome.botWon:
        return 'You Lost!';
      case RoundOutcome.userWon:
        return 'You Won!';
      case RoundOutcome.draw:
        return 'Draw!';
    }
  }
}
