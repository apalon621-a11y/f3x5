import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lessons3month/model/prefs/shared_prefs.dart';
import 'package:lessons3month/view/main/cubit/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('theme preference persists when ThemeCubit is recreated', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = SharedPrefs(await SharedPreferences.getInstance());

    final initialCubit = ThemeCubit(prefs);
    expect(initialCubit.state, ThemeMode.light);

    await initialCubit.toggleTheme();
    expect(initialCubit.state, ThemeMode.dark);
    await initialCubit.close();

    final recreatedCubit = ThemeCubit(prefs);
    expect(recreatedCubit.state, ThemeMode.dark);

    await recreatedCubit.toggleTheme();
    expect(recreatedCubit.state, ThemeMode.light);
    await recreatedCubit.close();
  });
}
