import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:gdg_ica/core/theme/theme.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeRepository _themeRepository;

  ThemeBloc(this._themeRepository)
    : super(ThemeState(themeData: AppTheme.darkTheme)) {

    on<ToggleThemeEvent>((event, emit) async {
      final isCurrentlyDark = state.themeData.brightness == Brightness.dark;

      final newTheme = isCurrentlyDark
          ? AppTheme.lightTheme
          : AppTheme.darkTheme;

      await _themeRepository.saveTheme(!isCurrentlyDark);
      emit(ThemeState(themeData: newTheme));
    });

    on<LoadThemeEvent>((event, emit) async {
      final isDark = await _themeRepository.loadTheme();
      emit(
        ThemeState(
          themeData: isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
        ),
      );
    });
  }

  void changeTheme() {
    add(ToggleThemeEvent());
  }

  void loadTheme() {
    add(LoadThemeEvent());
  }
}
