import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _gradientShiftAnimation;
  List<Particle> particles = [];

  @override
  void initState() {
    super.initState();

    // Create particle animation controller
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 20))
          ..repeat();

    // Opacity animation for watermark shine effect
    _opacityAnimation = Tween<double>(begin: 0.4, end: 0.9).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutSine,
      ),
    );

    // Gradient shift animation for professional shine effect
    _gradientShiftAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );

    // Generate particles
    for (int i = 0; i < 40; i++) {
      particles.add(Particle());
    }

    // Navigate after 4 seconds
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size for responsive scaling
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    
    // Calculate responsive sizes based on screen dimensions
    final double logoSize = screenWidth * 0.25; // 25% of screen width
    final double titleFontSize = screenWidth * 0.08; // 8% of screen width
    final double subtitleFontSize = screenWidth * 0.04; // 4% of screen width
    // Reduced watermark font size to ensure it fits on one line
    final double watermarkFontSize = screenWidth * 0.06; // 6% of screen width

    return Scaffold(
      backgroundColor: const Color(0xFF1565C0), // Deep Blue
      body: Stack(
        children: [
          // Animated Particles (background)
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: ParticlePainter(particles),
                size: Size.infinite,
              );
            },
          ),

          // Diagonal Watermark with Professional Shining Effect
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: -30 * pi / 180, // Reduced angle from -45 to -30 degrees for better fit
                  child: Opacity(
                    opacity: _opacityAnimation.value,
                    child: ShaderMask(
                      shaderCallback: (bounds) {
                        // Create a moving gradient for shine effect
                        return LinearGradient(
                          begin: Alignment(-1.0 + _gradientShiftAnimation.value * 2, -1.0),
                          end: Alignment(1.0, 1.0),
                          colors: const [
                            Color(0xFFFFD700), // Gold
                            Color(0xFFFFA500), // Orange
                            Color(0xFFFF4500), // Orange Red
                            Color(0xFFFF69B4), // Hot Pink
                            Color(0xFFFFD700), // Gold
                          ],
                          stops: const [0.0, 0.3, 0.6, 0.9, 1.0],
                        ).createShader(
                          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                        );
                      },
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "PANASS ZAN ACADEMY",
                          style: TextStyle(
                            color: Colors.white, // Base color (will be masked by gradient)
                            fontSize: watermarkFontSize,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2, // Reduced letter spacing
                            shadows: [
                              Shadow(
                                color: Colors.white.withOpacity(0.8),
                                blurRadius: 15,
                                offset: const Offset(0, 0),
                              ),
                              Shadow(
                                color: Colors.amber.withOpacity(0.5),
                                blurRadius: 25,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1, // Force single line
                          overflow: TextOverflow.visible, // Allow text to be visible
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Main Content (foreground)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo with subtle glow
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/elimunotes.png',
                    width: logoSize,
                    height: logoSize,
                  ),
                ),

                SizedBox(height: screenHeight * 0.02), // 2% of screen height

                // Title with subtle shine
                ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white,
                        Colors.white.withOpacity(0.8),
                        Colors.amber.shade100,
                      ],
                    ).createShader(bounds);
                  },
                  child: Text(
                    "Elimu Notes",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.amber.withOpacity(0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.01), // 1% of screen height

                // Horizontal Line
                Container(
                  width: screenWidth * 0.3, // 30% of screen width
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.3),
                        Colors.white,
                        Colors.white.withOpacity(0.3),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.01), // 1% of screen height

                // Subtitle Section (Three Lines)
                Column(
                  children: [
                    Text(
                      "Jifunze Popote Ulipo",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: subtitleFontSize,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.amber.withOpacity(0.2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.008),

                    // KUPITIA (Highlighted Middle Line)
                    Text(
                      "KUPITIA",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.amberAccent,
                        fontSize: subtitleFontSize * 0.85,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                        shadows: [
                          Shadow(
                            color: Colors.amber.withOpacity(0.4),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.005),

                    Text(
                      "Panass Zan Academy",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: subtitleFontSize * 0.95,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1,
                        shadows: [
                          Shadow(
                            color: Colors.amber.withOpacity(0.15),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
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