import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/core/extensions/extension.dart';
import 'package:news/modules/home/layout/layout_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ZoomIn(
                  duration: Duration(seconds: 2),
                  child: Image.asset("assets/images/app_logo.png"),
                ),
              ),
            ),
            Center(
              child: FadeInUp(
                duration: Duration(seconds: 2),
                onFinish: (direction){
                  LayoutScreen().goReplace();
                },
                child: Image.asset("assets/images/route_logo.png", width: 200),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
