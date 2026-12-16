import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeflow/core/database/cache/cache_helper.dart';
import 'package:material_ui/material_ui.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String _themeKey = 'lifeflow_theme_is_dark';

  bool _isSaving = false;

  ThemeCubit()
    : super(
        (CacheHelper.sharedPreferences.getBool(_themeKey) ?? CacheHelper.isDark)
            ? ThemeMode.dark
            : ThemeMode.light,
      );

  Future<void> changeTheme(bool isDark) async {
    final newTheme = isDark ? ThemeMode.dark : ThemeMode.light;

    if (_isSaving || state == newTheme) return;

    _isSaving = true;

    try {
      final saved = await CacheHelper.sharedPreferences.setBool(
        _themeKey,
        isDark,
      );

      if (!saved) {
        throw StateError('Failed to save theme preference');
      }

      if (!isClosed) {
        emit(newTheme);
      }
    } finally {
      _isSaving = false;
    }
  }
}
