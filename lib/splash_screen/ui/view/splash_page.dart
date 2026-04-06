import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:sample_app/assets_gen/assets.gen.dart';
import 'package:sample_app/home/home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const routeName = 'splash';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(vsync: this);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Lottie.asset(
          Assets.animations.mpfLogoLottie,
          controller: controller,
          onLoaded: (composition) {
            controller
              ..duration = composition.duration
              ..forward().whenComplete(() {
                context.goNamed(HomePage.routeName);
              });
          },
        ),
      ),
    );
  }
}
