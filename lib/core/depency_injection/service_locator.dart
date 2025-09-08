import 'package:gdg_ica/core/theme/theme_bloc/theme_bloc.dart';
import 'package:gdg_ica/core/theme/theme_repository.dart';
import 'package:gdg_ica/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:gdg_ica/features/auth/data/repositories/auth_repository.dart';
import 'package:gdg_ica/features/auth/domain/repositories/auth_repository_impl.dart';
import 'package:gdg_ica/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void serviceLocatorInit() {
  // Repositories
  getIt.registerSingleton<ThemeRepository>(ThemeRepository());
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(AuthFirebaseDataSource()));

  // BLocs
  getIt.registerSingleton(ThemeBloc(getIt<ThemeRepository>()));
  getIt.registerLazySingleton(() => AuthBloc(getIt<AuthRepository>()));

}
