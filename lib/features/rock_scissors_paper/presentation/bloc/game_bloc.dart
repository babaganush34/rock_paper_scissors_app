import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_result.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/usecases/load_score_usecase.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/usecases/persist_score_usecase.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/usecases/play_game_usecase.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'game_event.dart';
part 'game_state.dart';

@Injectable()
class GameBloc extends Bloc<GameEvent, GameState> {
  final PlayGameUsecase _playGameUsecase;
  final LoadScoreUsecase _loadScoreUsecase;
  final PersistScoreUsecase _persistScoreUsecase;
  Score _score = Score();
  final Talker _talker;

  GameBloc(
    PlayGameUsecase playGameUsecase,
    Talker talker,
    LoadScoreUsecase loadScoreUsecase,
    PersistScoreUsecase persistScoreUsecase,
  ) : _persistScoreUsecase = persistScoreUsecase,
      _loadScoreUsecase = loadScoreUsecase,
      _playGameUsecase = playGameUsecase,
      _talker = talker,
      super(GameInitial()) {
    on<PlayGameEvent>(_onPlay);
    on<ResetGameEvent>(_onReset);
    on<LoadScoreEvent>(_onLoadScore);
  }

  @override
  void onTransition(Transition<GameEvent, GameState> transition) {
    _talker.info(
      'Переход из ${transition.currentState} в ${transition.nextState}',
    );
    super.onTransition(transition);
  }

  void _onPlay(PlayGameEvent event, Emitter<GameState> emit) async {
    emit(LoadingState());
    try {
      final result = await _playGameUsecase.execute(event.choice);
      await result.fold(
        (failure) async {
          emit(ErrorState(message: failure.message));
        },
        (success) async {
          if (success.outcome == RoundOutcome.userWon) {
            _score = _score.copyWith(userCount: _score.userCount + 1);
          } else if (success.outcome == RoundOutcome.botWon) {
            _score = _score.copyWith(botCount: _score.botCount + 1);
          }
          await _persistScoreUsecase.execute(_score);
          emit(PlayGameState(result: success, score: _score));
        },
      );
    } catch (e, s) {
      _talker.handle(e, s, 'Критическая ошибка в BLoC');
      emit(ErrorState(message: e.toString()));
    }
  }

  void _onReset(ResetGameEvent event, Emitter<GameState> emit) async {
    emit(LoadingState());
    _score = Score(userCount: 0, botCount: 0);
    await _persistScoreUsecase.execute(_score);
    emit(GameInitial());
  }

  void _onLoadScore(LoadScoreEvent event, Emitter<GameState> emit) async {
    _score = await _loadScoreUsecase.execute(null);
    emit(PlayGameState(score: _score, result: null));
  }
}
