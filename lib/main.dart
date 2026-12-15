import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/data_source.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/model/prefs/shared_prefs.dart';
import 'package:lessons3month/model/repo/calculation_repo.dart';
import 'package:lessons3month/model/repo/note_repo.dart';
import 'package:lessons3month/route/auto_router.dart';
import 'package:lessons3month/view/main/cubit/note_cubit.dart';
import 'package:lessons3month/view/main/cubit/theme_cubit.dart';
import 'package:lessons3month/viewmodel/repo/calculation_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final sharedPrefs = SharedPrefs(prefs);
  final appDatabase = AppDatabase();
  final dataSource = DataSourceImpl(sharedPrefs, appDatabase);

  runApp(MainApp(dataSource: dataSource, sharedPrefs: sharedPrefs));
}

class MainApp extends StatelessWidget {
  MainApp({super.key, required this._dataSource, required this._sharedPrefs});

  final AutoRouter _router = AutoRouter();
  final DataSource _dataSource;
  final SharedPrefs _sharedPrefs;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<CalculationRepository>(
      create: (context) => CalculationRepositoryImpl(_dataSource),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => NoteCubit(NoteRepositoryImpl(_dataSource)),
          ),
          BlocProvider(create: (context) => ThemeCubit(_sharedPrefs)),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp.router(
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: themeMode,
            routerConfig: _router.config(),
          ),
        ),
      ),
    );
  }
}
