import 'package:fd_transaction/provider/fd_payment_provider.dart';
import 'package:fd_transaction/provider/fd_transaction_provider.dart';
import 'package:fd_transaction/provider/home_provider.dart';
import 'package:fd_transaction/provider/validate_product_provider.dart';
import 'package:fd_transaction/ui/intro/splash_page.dart';
import 'package:fd_transaction/utils/constants/app_loader.dart';
import 'package:fd_transaction/utils/di/app_di.dart';
import 'package:fd_transaction/utils/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setPreferredOrientations();
  await setupLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => FDTransactionProvider()),
        ChangeNotifierProvider(create: (_) => FdPaymentProvider()),
        ChangeNotifierProvider(create: (_) => ValidateProductProvider()),
      ],
      child: ResponsiveSizer(builder: (context, orientation, screenType) {
        return OverlaySupport.global(
          child: GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Fd Transaction',
            theme: ThemeData(
              useMaterial3: true,
              cardTheme: const CardTheme(surfaceTintColor: Colors.white),
            ),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
                child: LoaderView(
                  child: child!,
                ),
              );
            },
            onGenerateRoute: AppRouter.generateRoute,
            home: const SplashPage(),
          ),
        );
      }),
    );
  }
}

Future<void> setPreferredOrientations() {
  return SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
}


