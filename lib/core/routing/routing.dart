import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_travaly_task/core/routing/defined_routes.dart';
import 'package:my_travaly_task/core/routing/page_transitions.dart';
import 'package:my_travaly_task/ui/login/login_screen.dart';

abstract class Routing {
  static Route generateRoute(RouteSettings settings) {
    try {
      String? name = settings.name;
      //var args = settings.arguments;
      switch (name) {
        case DefinedRoutes.loginScreen:
          return PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const LoginScreen(),
            transitionsBuilder: PageTransitions.fadeTransition,
          );

        default:
          return _errorRoute();
      }
    } catch (e) {
      return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) {
        return Material(
          child: Container(
            color: Colors.red,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    "Error! You Have Navigated To A Wrong Route. Or Navigated With Wrong Arguments",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
