part of 'game_bloc.dart';

abstract class GameEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

final class PlayGameEvent extends GameEvent {
  PlayGameEvent({required this.choice});

  final GameChoice choice;

  @override
  List<Object?> get props => [choice];
}

final class ResetGameEvent extends GameEvent {}

final class LoadScoreEvent extends GameEvent {}
