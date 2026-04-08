import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/core/error/failure.dart';
import 'package:rock_scissors_paper_app/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/repository/game_repository.dart';

@lazySingleton
class PlayGameUsecase implements Usecase<GameResult, GameChoice> {
  PlayGameUsecase(this._repository);

  final GameRepository _repository;

  @override
  Future<Either<Failure, GameResult>> execute(params) {
    return _repository.play(params);
  }
}
