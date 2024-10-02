import 'dart:async';
import 'package:fd_transaction/ui/home/home_page.dart';
import 'package:flutter/material.dart';
import '../../../base/base_page.dart';

class SplashPage extends BasePage {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends BaseState<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pop(context);
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return const HomePage();
      }));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.white,
            child:  Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Image.asset(
                  'assets/img_splash.png'
                ),
              ),
            )));
  }
}
