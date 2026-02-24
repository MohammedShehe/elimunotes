import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    // Responsive sizes
    final double titleFontSize = screenWidth * 0.09; // 9% of screen width
    final double mediumFontSize = screenWidth * 0.07; // 7% of screen width
    final double smallFontSize = screenWidth * 0.04; // 4% of screen width
    final double buttonWidth = screenWidth * 0.8; // 80% of screen width
    final double buttonHeight = screenHeight * 0.07; // 7% of screen height
    final double buttonFontSize = screenWidth * 0.055; // 5.5% of screen width

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/welcome.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              children: [
                // Spacer to push content to center
                const Spacer(flex: 2),
                
                // Main content centered
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // "Karibu kwenye" - White with fun style
                    Text(
                      "Karibu kwenye",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w800,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 2,
                        shadows: [
                          Shadow(
                            color: Colors.cyan.withOpacity(0.6),
                            blurRadius: 15,
                            offset: const Offset(2, 2),
                          ),
                          Shadow(
                            color: Colors.purple.withOpacity(0.4),
                            blurRadius: 20,
                            offset: const Offset(-2, -2),
                          ),
                          // Add dark outline for better visibility on background
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 10,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.03),

                    // "---App ya----" with horizontal lines beside the word
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Left horizontal line - Gold
                        Container(
                          width: screenWidth * 0.15,
                          height: 3,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent, 
                                const Color(0xFFFFD700), // Gold
                                const Color(0xFFFFD700), // Gold
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        
                        SizedBox(width: screenWidth * 0.02),
                        
                        // "App ya" text - White (removed ShaderMask)
                        Text(
                          "App ya",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: mediumFontSize * 1.2,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 3,
                            shadows: [
                              Shadow(
                                color: Colors.pink.withOpacity(0.5),
                                blurRadius: 20,
                                offset: const Offset(3, 3),
                              ),
                              Shadow(
                                color: Colors.blue.withOpacity(0.5),
                                blurRadius: 15,
                                offset: const Offset(-3, -3),
                              ),
                              // Gold outline
                              Shadow(
                                color: const Color(0xFFFFD700).withOpacity(0.7),
                                blurRadius: 15,
                                offset: const Offset(0, 0),
                              ),
                              // Add dark outline
                              Shadow(
                                color: Colors.black.withOpacity(0.6),
                                blurRadius: 8,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(width: screenWidth * 0.02),
                        
                        // Right horizontal line - Gold
                        Container(
                          width: screenWidth * 0.15,
                          height: 3,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFFFD700), // Gold
                                const Color(0xFFFFD700), // Gold
                                Colors.transparent,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.04),

                    // "PANASS ZAN" - Gold and White
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "PANASS ",
                            style: TextStyle(
                              color: const Color(0xFFFFD700), // Gold
                              fontSize: titleFontSize * 1.3,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
                              shadows: [
                                Shadow(
                                  color: Colors.orange.withOpacity(0.5),
                                  blurRadius: 20,
                                  offset: const Offset(2, 2),
                                ),
                                Shadow(
                                  color: Colors.yellow.withOpacity(0.3),
                                  blurRadius: 15,
                                  offset: const Offset(-2, -2),
                                ),
                                // White glow
                                Shadow(
                                  color: Colors.white.withOpacity(0.5),
                                  blurRadius: 15,
                                  offset: const Offset(0, 0),
                                ),
                                // Dark outline for visibility
                                Shadow(
                                  color: Colors.black.withOpacity(0.7),
                                  blurRadius: 8,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                          TextSpan(
                            text: "ZAN",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: titleFontSize * 1.3,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
                              shadows: [
                                Shadow(
                                  color: Colors.cyan.withOpacity(0.5),
                                  blurRadius: 20,
                                  offset: const Offset(2, 2),
                                ),
                                Shadow(
                                  color: Colors.purple.withOpacity(0.3),
                                  blurRadius: 15,
                                  offset: const Offset(-2, -2),
                                ),
                                // Gold outline
                                Shadow(
                                  color: const Color(0xFFFFD700).withOpacity(0.7),
                                  blurRadius: 15,
                                  offset: const Offset(0, 0),
                                ),
                                // Dark outline for visibility
                                Shadow(
                                  color: Colors.black.withOpacity(0.7),
                                  blurRadius: 8,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    // "ACADEMY" - Gold
                    Text(
                      "ACADEMY",
                      style: TextStyle(
                        color: const Color(0xFFFFD700), // Gold
                        fontSize: titleFontSize * 1.3,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                        shadows: [
                          Shadow(
                            color: Colors.orange.withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(2, 2),
                          ),
                          Shadow(
                            color: Colors.yellow.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(-2, -2),
                          ),
                          // White glow
                          Shadow(
                            color: Colors.white.withOpacity(0.5),
                            blurRadius: 15,
                            offset: const Offset(0, 0),
                          ),
                          // Dark outline for visibility
                          Shadow(
                            color: Colors.black.withOpacity(0.7),
                            blurRadius: 8,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 3),

                // "Endelea" Button at the bottom - Dark Green with Gold Border
                Container(
                  margin: EdgeInsets.only(bottom: screenHeight * 0.03),
                  width: buttonWidth,
                  height: buttonHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: const Color(0xFFFFD700), // Gold border
                      width: 3,
                    ),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF006400), // Dark Green
                        Color(0xFF228B22), // Forest Green
                        Color(0xFF32CD32), // Lime Green (for slight variation)
                        Color(0xFF228B22), // Forest Green
                        Color(0xFF006400), // Dark Green
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      stops: [0.0, 0.3, 0.6, 0.9, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF006400).withOpacity(0.7),
                        blurRadius: 25,
                        spreadRadius: 5,
                        offset: const Offset(0, 0),
                      ),
                      BoxShadow(
                        color: const Color(0xFFFFD700).withOpacity(0.5), // Gold shadow
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () {
                        // TODO: Navigate to main app screen
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Navigating to main app...",
                              style: TextStyle(
                                fontSize: smallFontSize,
                              ),
                            ),
                            backgroundColor: const Color(0xFF006400), // Dark Green
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Center(
                        child: Text(
                          "Endelea",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: buttonFontSize,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.5),
                                blurRadius: 5,
                                offset: const Offset(1, 1),
                              ),
                              Shadow(
                                color: const Color(0xFFFFD700).withOpacity(0.5), // Gold
                                blurRadius: 10,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}