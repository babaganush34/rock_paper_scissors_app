import 'dart:math';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/core/error/failure.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/data/datasources/local_datasources/counts_local_datasource.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/repository/game_repository.dart';
import 'package:rock_scissors_paper_app/main.dart';

@LazySingleton(as: GameRepository)
class GameRepositoryImpl implements GameRepository {
  GameRepositoryImpl(this._countsLocalDatasource);

  final CountsLocalDatasource _countsLocalDatasource;

  @override
  Future<Either<Failure, GameResult>> play(GameChoice userChoice) async {
    try {
      final botChoice = GameChoice.values[Random().nextInt(3)];
      final outcome = _determineOutcome(userChoice, botChoice);
      return Right(
        GameResult(
          userChoice: userChoice,
          botChoice: botChoice,
          outcome: outcome,
        ),
      );
    } catch (e, s) {
      talkerFlutter.handle(e, s, 'Error in Repository Impl');
      return Left(UnimplementedFailure(message: e.toString()));
    }
  }

  RoundOutcome _determineOutcome(GameChoice user, GameChoice bot) {
    if (user == bot) return RoundOutcome.draw;

    final userWins =
        (user == GameChoice.rock && bot == GameChoice.scissors) ||
        (user == GameChoice.paper && bot == GameChoice.rock) ||
        (user == GameChoice.scissors && bot == GameChoice.paper);

    return userWins ? RoundOutcome.userWon : RoundOutcome.botWon;
  }

  @override
  Future<Score> getSavedScore() async {
    return await _countsLocalDatasource.loadFullStore();
  }

  @override
  Future<void> persistScore(Score score) async {
    await _countsLocalDatasource.saveFullScore(score);
  }
}
