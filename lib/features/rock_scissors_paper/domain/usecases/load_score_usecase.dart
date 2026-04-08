import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/repository/game_repository.dart';

@lazySingleton
class LoadScoreUsecase {
  final GameRepository _repository;

  LoadScoreUsecase(this._repository);

  Future<Score> execute(void params) {
    return _repository.getSavedScore();
  }
}
