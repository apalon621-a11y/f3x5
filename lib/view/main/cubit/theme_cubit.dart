import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/prefs/shared_prefs.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPrefs _sharedPrefs;

  ThemeCubit(this._sharedPrefs)
    : super(_sharedPrefs.getDarkMode() ? ThemeMode.dark : ThemeMode.light);

  Future<void> toggleTheme() async {
    final nextTheme = state == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await _sharedPrefs.saveDarkMode(nextTheme == ThemeMode.dark);
    emit(nextTheme);
  }
}
