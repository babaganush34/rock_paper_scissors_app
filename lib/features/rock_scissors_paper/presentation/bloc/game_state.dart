part of 'game_bloc.dart';

abstract class GameState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class GameInitial extends GameState {}

final class LoadingState extends GameState {}

final class ErrorState extends GameState {
  ErrorState({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

final class PlayGameState extends GameState {
  PlayGameState({required this.result, required this.score});

  final GameResult? result;
  final Score score;

  @override
  List<Object?> get props => [result, score];
}
