import 'package:go_router/go_router.dart';
import 'package:unitask/app/router/app_page.dart';
import 'package:unitask/ui/pages/login/login_page.dart';
import 'package:unitask/ui/pages/signup/signup_page.dart';

final appRouter = GoRouter(
  initialLocation: AppPage.login.path,
  routes: [
    GoRoute(
      path: AppPage.login.path,
      name: AppPage.login.name,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppPage.signup.path,
      name: AppPage.signup.name,
      builder: (context, state) => const SignupPage(),
    ),
  ],
);
