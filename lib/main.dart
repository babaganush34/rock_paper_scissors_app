import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:rock_scissors_paper_app/core/di/inject_module.dart';
import 'package:rock_scissors_paper_app/features/rock_scissors_paper/presentation/pages/game_page.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

final talkerFlutter = TalkerFlutter.init(
  settings: TalkerSettings(
    enabled: true,
    useConsoleLogs: true,
    maxHistoryItems: 1000,
    colors: {
      TalkerKey.info: AnsiPen()..blue(),
      TalkerKey.error: AnsiPen()..red(),
      TalkerKey.warning: AnsiPen()..yellow(),
    },
  ),
  logger: TalkerLogger(
    settings: TalkerLoggerSettings(maxLineWidth: 120, enableColors: true),
  ),
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  getIt.registerSingleton<Talker>(talkerFlutter);
  Bloc.observer = TalkerBlocObserver(
    talker: talkerFlutter,
    settings: TalkerBlocLoggerSettings(
      enabled: true,
      printEvents: true,
      printTransitions: true,
      printChanges: true,
      printClosings: true,
      printCreations: true,
    ),
  );
  talkerFlutter.info('App Started');
  runTalkerZonedGuarded(talkerFlutter, () => runApp(const MyApp()), (
    Object error,
    StackTrace stack,
  ) {
    talkerFlutter.handle(error, stack, 'Uncaught app exception');
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: GamePage());
  }
}
