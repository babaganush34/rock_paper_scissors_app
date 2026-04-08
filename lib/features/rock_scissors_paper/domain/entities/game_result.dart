import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';

enum RoundOutcome { userWon, botWon, draw }

class GameResult {
  GameResult({
    required this.userChoice,
    required this.botChoice,
    required this.outcome,
  });

  final GameChoice botChoice;
  final GameChoice userChoice;
  final RoundOutcome outcome;
}
