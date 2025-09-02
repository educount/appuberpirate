import 'package:flutter/material.dart';
import '../UI/views/login_view.dart';
import '../UI/views/choose_ride_view.dart';
import '../UI/views/ride_summary_view.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginView());
      case '/chooseRide':
        return MaterialPageRoute(builder: (_) => const ChooseRideView());
      case '/rideSummary':
        return MaterialPageRoute(builder: (_) => const RideSummaryView());
      default:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(
                  body: Center(child: Text("Ruta no encontrada")),
                ));
    }
  }
}
