import 'package:flutter/material.dart';
import 'package:rock_scissors_paper_app/core/constants/app_constants.dart';
import 'package:rock_scissors_paper_app/core/di/inject_module.dart';
import 'package:rock_scissors_paper_app/core/extensions/images_extension.dart';
import 'package:rock_scissors_paper_app/core/extensions/win_condition_color_extension.dart';
import 'package:rock_scissors_paper_app/core/extensions/win_condition_text_extension.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/game_choice.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/domain/entities/score.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/presentation/bloc/game_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/presentation/widgets/choice_button_widget.dart';
import 'package:rock_scissors_paper_app/main.dart';
import 'package:talker_flutter/talker_flutter.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final _bloc = getIt<GameBloc>();

  @override
  void initState() {
    _bloc.add(LoadScoreEvent());
    super.initState();
  }

  void _navigateToTalkerScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TalkerScreen(talker: talkerFlutter)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Game App'),
          actions: [
            IconButton(
              onPressed: () => _navigateToTalkerScreen(),
              icon: Icon(Icons.flutter_dash),
            ),
          ],
        ),
        body: BlocConsumer<GameBloc, GameState>(
          listener: (context, state) {
            if (state is ErrorState) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  icon: const Icon(Icons.error, color: Colors.red),
                  title: Text(state.toString()),
                  content: const Text(
                    'An error occurred while processing the game.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            }
          },
          bloc: _bloc,
          builder: (context, state) {
            return _buildGameBody(state);
          },
        ),
      ),
    );
  }

  Widget _buildGameBody(GameState state) {
    final score = state is PlayGameState ? state.score : Score();
    final result = state is PlayGameState ? state.result : null;
    final isLoading = state is LoadingState;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: AppConstants.mediumHeight),
        Column(
          children: [
            Text(
              'Bot: ${score.botCount} VS User: ${score.userCount}',
              style: TextStyle(fontSize: AppConstants.largeHeight),
            ),
            Text(
              result?.outcome.interpret ?? 'Your turn',
              style: TextStyle(
                fontSize: AppConstants.largeHeight,
                color: result?.outcome.color,
              ),
            ),
          ],
        ),
        SizedBox(height: AppConstants.largeHeight),
        Expanded(
          child: isLoading
              ? Center(child: CircularProgressIndicator())
              : Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    result != null
                        ? Image.asset(
                            result.botChoice.imagePath,
                            height: AppConstants.hugeSize,
                          )
                        : Icon(Icons.help_outline, size: AppConstants.hugeSize),
                    Divider(),
                    result != null
                        ? Image.asset(
                            result.userChoice.imagePath,
                            height: AppConstants.hugeSize,
                          )
                        : Icon(
                            Icons.person_outline,
                            size: AppConstants.hugeSize,
                          ),
                  ],
                ),
        ),
        _buildActionButtons(isLoading),
        _buildResetButton(),
      ],
    );
  }

  Widget _buildActionButtons(bool disabled) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: GameChoice.values
              .map(
                (choice) => buildButton(
                  choice.displayName,
                  onTap: disabled
                      ? null
                      : () => _bloc.add(PlayGameEvent(choice: choice)),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildResetButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: InkWell(
        onTap: () {
          _bloc.add(ResetGameEvent());
        },
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.redAccent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.refresh),
              Text('Restart', style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
