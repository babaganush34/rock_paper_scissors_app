// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:talker_flutter/talker_flutter.dart' as _i207;

import '../../features/rock_scissors_paper/data/datasources/local_datasources/counts_local_datasource.dart'
    as _i839;
import '../../features/rock_scissors_paper/data/repository_impl/game_repository_impl.dart'
    as _i1037;
import '../../features/rock_scissors_paper/domain/repository/game_repository.dart'
    as _i1039;
import '../../features/rock_scissors_paper/domain/usecases/load_score_usecase.dart'
    as _i1008;
import '../../features/rock_scissors_paper/domain/usecases/persist_score_usecase.dart'
    as _i136;
import '../../features/rock_scissors_paper/domain/usecases/play_game_usecase.dart'
    as _i11;
import '../../features/rock_scissors_paper/presentation/bloc/game_bloc.dart'
    as _i432;
import 'inject_module.dart' as _i394;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i839.CountsLocalDatasource>(
      () => _i839.CountsLocalDatasource(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i1039.GameRepository>(
      () => _i1037.GameRepositoryImpl(gh<_i839.CountsLocalDatasource>()),
    );
    gh.lazySingleton<_i1008.LoadScoreUsecase>(
      () => _i1008.LoadScoreUsecase(gh<_i1039.GameRepository>()),
    );
    gh.lazySingleton<_i136.PersistScoreUsecase>(
      () => _i136.PersistScoreUsecase(gh<_i1039.GameRepository>()),
    );
    gh.lazySingleton<_i11.PlayGameUsecase>(
      () => _i11.PlayGameUsecase(gh<_i1039.GameRepository>()),
    );
    gh.factory<_i432.GameBloc>(
      () => _i432.GameBloc(
        gh<_i11.PlayGameUsecase>(),
        gh<_i207.Talker>(),
        gh<_i1008.LoadScoreUsecase>(),
        gh<_i136.PersistScoreUsecase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i394.RegisterModule {}
