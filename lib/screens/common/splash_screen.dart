import 'package:flutter/material.dart';
import 'dart:async';
import '../auth/login_screen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  final storage = FlutterSecureStorage();

  late AnimationController _iconController;
  late Animation<double> _iconAnimation;
  late AnimationController _textController;
  String displayedText = "";
  final String fullText = "Distribusi Hasil Tani";

  @override
  void initState() {
    super.initState();

    // Icon scale animation
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _iconAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _iconController, curve: Curves.easeInOut),
    );

    // Text typing effect
    _textController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: fullText.length * 150),
    );

    _textController.addListener(() {
      setState(() {
        int currentLength =
            (_textController.value * fullText.length).ceil();
        displayedText = fullText.substring(0, currentLength);
      });
    });

    _textController.forward();

    // Timer untuk pindah ke LoginScreen
    Timer(const Duration(seconds: 5), () async {
      String? token = await storage.read(key: 'token');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => token == null ? LoginScreen() : LoginScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _iconController.dispose();
    _textController.dispose();
    super.dispose();
  }

  Widget _buildLoadingDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity((index + 1) / 3),
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient + animasi daun sederhana
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green, Colors.lightGreenAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Bisa tambahkan widget posisi daun animasi nanti di sini
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _iconAnimation,
                  child: const Icon(Icons.agriculture,
                      size: 120, color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(
                  displayedText,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 2,
                        color: Colors.black26,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                _buildLoadingDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
