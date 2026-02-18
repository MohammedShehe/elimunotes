import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<Particle> particles = [];

  @override
  void initState() {
    super.initState();

    // Create particle animation controller
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 20))
          ..repeat();

    // Generate particles
    for (int i = 0; i < 40; i++) {
      particles.add(Particle());
    }

    // Optional: Navigate after 4 seconds
    Timer(const Duration(seconds: 4), () {
      // TODO: Navigate to Home Screen
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0), // Deep Blue
      body: Stack(
        children: [
          // Animated Particles
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: ParticlePainter(particles),
                size: Size.infinite,
              );
            },
          ),

          // Main Content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo
                Image.asset(
                  'assets/elimunotes.png',
                  width: 120,
                  height: 120,
                ),

                const SizedBox(height: 20),

                // Title
                const Text(
                  "Elimu Notes",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // Horizontal Line
                Container(
                  width: 150,
                  height: 2,
                  color: Colors.white,
                ),

                const SizedBox(height: 8),

                // Subtitle
                const Text(
                  "Jifunze Popote Ulipo",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Watermark
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: const Center(
              child: Text(
                "PANASS ZAN ACADEMY",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Particle Model
class Particle {
  double x = Random().nextDouble();
  double y = Random().nextDouble();
  double radius = Random().nextDouble() * 3 + 1;
  double speed = Random().nextDouble() * 0.002 + 0.001;
}

// Particle Painter
class ParticlePainter extends CustomPainter {
  final List<Particle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    for (var particle in particles) {
      final offset =
          Offset(particle.x * size.width, particle.y * size.height);

      canvas.drawCircle(offset, particle.radius, paint);

      // Move particle
      particle.y -= particle.speed;

      if (particle.y < 0) {
        particle.y = 1;
        particle.x = Random().nextDouble();
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
