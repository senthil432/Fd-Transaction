import 'package:fd_transaction/ui/home/home_page.dart';
import 'package:flutter/material.dart';
import '../../ui/fdtrans/fd_payment_page.dart';
import '../../ui/fdtrans/fd_transaction_page.dart';
import '../../ui/fdtrans/validate_product_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case HomePage.id:
        {
          return MaterialPageRoute(
            builder: (_) => const HomePage(),
            settings: settings,
          );
        }
      case FdPaymentPage.id:
        {
          return MaterialPageRoute(
            builder: (_) => const FdPaymentPage(),
            settings: settings,
          );
        }
      case ValidateProductPage.id:
        {
          return MaterialPageRoute(
            builder: (_) => const ValidateProductPage(),
            settings: settings,
          );
        }
      case FDTransactionPage.id:
        {
          return MaterialPageRoute(
            builder: (_) => const FDTransactionPage(),
            settings: settings,
          );
        }
      default:
        {
          return MaterialPageRoute(
              builder: (_) => const FdPaymentPage(), settings: settings);
        }
    }
  }
}
