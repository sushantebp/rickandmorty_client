import 'package:auto_route/auto_route.dart';
import 'package:rickandmorty_client/features/main/presentation/screens/main_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter._();
  static final AppRouter instance = AppRouter._();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(initial: true, page: MainRoute.page),
  ];
}
