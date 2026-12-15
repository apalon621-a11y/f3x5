import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/view/calculator/calculation_history_page.dart';
import 'package:lessons3month/view/detail/detail_page.dart';
import 'package:lessons3month/view/main/main_page.dart';
import 'package:lessons3month/view/profile/profile_page.dart';

part 'auto_router.gr.dart';

@AutoRouterConfig()
class AutoRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: MainRoute.page, initial: true),
    AutoRoute(page: CalculationHistoryRoute.page),
    AutoRoute(page: DetailRoute.page, initial: false),
    AutoRoute(page: ProfileRoute.page, initial: false),
  ];
}
