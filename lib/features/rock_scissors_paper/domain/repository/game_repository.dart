import 'package:dartz/dartz.dart';
import 'package:rock_scissors_paper_app/core/error/failure.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';

abstract class GameRepository {
  Future<Either<Failure, GameResult>> play(GameChoice userChoice);

  Future<Score> getSavedScore();

  Future<void> persistScore(Score score);
}
