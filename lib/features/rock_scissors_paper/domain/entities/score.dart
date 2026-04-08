import 'package:rock_scissors_paper_app/core/constants/typedef.dart';

class Score {
  Score({this.botCount = 0, this.userCount = 0});

  final int userCount;
  final int botCount;

  Score copyWith({int? userCount, int? botCount}) => Score(
    botCount: botCount ?? this.botCount,
    userCount: userCount ?? this.userCount,
  );

  JSON toJson() => {'user': userCount, 'bot': botCount};

  factory Score.fromJson(JSON json) =>
      Score(userCount: json['user'], botCount: json['bot']);
}
