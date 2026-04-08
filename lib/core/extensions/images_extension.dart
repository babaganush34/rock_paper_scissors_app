import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';

extension GameChoiceExtension on GameChoice {
  String get imagePath {
    switch (this) {
      case GameChoice.rock:
        return 'assets/images/rock.jpg';
      case GameChoice.paper:
        return 'assets/images/paper.jpg';
      case GameChoice.scissors:
        return 'assets/images/scissors.jpg';
    }
  }

  String get displayName {
    switch (this) {
      case GameChoice.rock:
        return 'Камень';
      case GameChoice.paper:
        return 'Бумага';
      case GameChoice.scissors:
        return 'Ножницы';
    }
  }
}
