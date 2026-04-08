import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/repository/game_repository.dart';

@lazySingleton
class PersistScoreUsecase {
  final GameRepository _repository;

  PersistScoreUsecase(this._repository);

  Future<void> execute(Score params) {
    return _repository.persistScore(params);
  }
}
