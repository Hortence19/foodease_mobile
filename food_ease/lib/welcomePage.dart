import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'onboarding.dart'; // ✅ import de la page suivante

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();

    // ⏳ Redirection après 10 secondes vers la page Onboarding
    Timer(const Duration(seconds: 10), () {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(seconds: 2),
          pageBuilder: (context, animation, secondaryAnimation) =>
              const Onboarding(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // 🎞️ Transition fluide en fondu
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // ⚙️ Barre d’état transparente + icônes claires
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      body:
          Container(
                width: double.infinity,
                height: double.infinity,
                // 🎨 Nouveau dégradé rouge → orange
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF4D4D), Color(0xFFFFA726)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const SafeArea(
                  child: Center(
                    child: Text(
                      "FoodEase",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              )
              // ✨ Animation du texte : fade + scale + shimmer
              .animate()
              .fadeIn(duration: 4.seconds)
              .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1))
              .shimmer(duration: 2.seconds, delay: 1.seconds),
    );
  }
}
