import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.splashGradient),
        child: Stack(
          children: [
            // Text "Foodgo" with Lobster font
            Positioned(
              top: 100,
              left: 40,
              child: Text(
                'Foodgo',
                style: GoogleFonts.lobster(
                  color: Colors.white,
                  fontSize: 60,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // Large Burger Image
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 100),
                child: Image.network(
                  'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=800&auto=format&fit=crop',
                  height: 350,
                  width: 350,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Optional: Shadow ellipse below the burger if you want to mimic Figma perfectly
            Positioned(
              bottom: 250,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 200,
                  height: 20,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
