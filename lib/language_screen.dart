import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> with SingleTickerProviderStateMixin {
  late AnimationController _handController;
  late Animation<Offset> _handAnimation;
  String? _selectedLanguage;
  
  @override
  void initState() {
    super.initState();
    
    // Initialize hand animation controller
    _handController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    
    // Hand movement animation from left to right
    _handAnimation = Tween<Offset>(
      begin: const Offset(-0.25, 0),
      end: const Offset(0.25, 0),
    ).animate(CurvedAnimation(
      parent: _handController,
      curve: Curves.easeInOut,
    ));
  }
  
  @override
  void dispose() {
    _handController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    
    // Responsive sizes - BIGGER MODALS
    final double modalWidth = screenWidth * 0.4; // 40% of screen width
    final double modalHeight = screenHeight * 0.3; // 30% of screen height
    final double buttonWidth = screenWidth * 0.8; // 80% of screen width
    final double buttonHeight = screenHeight * 0.07; // 7% of screen height
    final double buttonFontSize = screenWidth * 0.045; // 4.5% of screen width
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/language.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              children: [
                // Top row with Back Icon
                Row(
                  children: [
                    // Back Button
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.3),
                          border: Border.all(
                            color: const Color(0xFFFFD700),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                
                // Top spacing
                SizedBox(height: screenHeight * 0.05),
                
                // Language Modals with Animated Hand
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Two modals side by side
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Kiswahili Modal (Left)
                          _buildLanguageModal(
                            context,
                            language: "Kiswahili",
                            translation: "Swahili",
                            icon: Icons.translate,
                            isSelected: _selectedLanguage == 'swahili',
                            onTap: () {
                              setState(() {
                                _selectedLanguage = 'swahili';
                              });
                            },
                            width: modalWidth,
                            height: modalHeight,
                          ),
                          
                          // Kiingereza Modal (Right)
                          _buildLanguageModal(
                            context,
                            language: "Kiingereza",
                            translation: "English",
                            icon: Icons.language,
                            isSelected: _selectedLanguage == 'english',
                            onTap: () {
                              setState(() {
                                _selectedLanguage = 'english';
                              });
                            },
                            width: modalWidth,
                            height: modalHeight,
                          ),
                        ],
                      ),
                      
                      // Animated Hand pointing (using icon)
                      AnimatedBuilder(
                        animation: _handAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(
                              _handAnimation.value.dx * screenWidth * 1.2,
                              -screenHeight * 0.08,
                            ),
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.2),
                                border: Border.all(
                                  color: const Color(0xFFFFD700),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFFD700).withOpacity(0.5),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.back_hand,
                                color: Colors.white,
                                size: 50,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                
                // Bottom buttons
                Column(
                  children: [
                    // HIFADHI/SAVE Button (appears after language selection)
                    if (_selectedLanguage != null)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        margin: EdgeInsets.only(bottom: screenHeight * 0.02),
                        width: buttonWidth,
                        height: buttonHeight,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: const Color(0xFFFFD700), // Gold border
                            width: 2,
                          ),
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF1E3C72), // Dark Blue
                              const Color(0xFF2A5298), // Blue
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFD700).withOpacity(0.3),
                              blurRadius: 15,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30),
                            onTap: () {
                              // Save selected language
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    _selectedLanguage == 'swahili' 
                                        ? "Lugha imehifadhiwa" 
                                        : "Language saved",
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  backgroundColor: const Color(0xFF006400),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Center(
                              child: Text(
                                _selectedLanguage == 'swahili' ? "HIFADHI" : "SAVE",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: buttonFontSize,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    
                    // ENDELEA/CONTINUE Button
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
                            Color(0xFF32CD32), // Lime Green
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
                          ),
                          BoxShadow(
                            color: const Color(0xFFFFD700).withOpacity(0.5),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: _selectedLanguage == null
                              ? null // Disable if no language selected
                              : () {
                                  // TODO: Navigate to main app with selected language
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        _selectedLanguage == 'swahili' 
                                            ? "Nenda kwenye programu kuu" 
                                            : "Navigating to main app...",
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      backgroundColor: const Color(0xFF006400),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                },
                          child: Center(
                            child: Text(
                              _selectedLanguage == 'swahili' ? "ENDELEA" : "CONTINUE",
                              style: TextStyle(
                                color: _selectedLanguage == null 
                                    ? Colors.white.withOpacity(0.5) 
                                    : Colors.white,
                                fontSize: buttonFontSize,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                shadows: [
                                  if (_selectedLanguage != null)
                                    const Shadow(
                                      color: Color(0xFFFFD700),
                                      blurRadius: 10,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildLanguageModal(
    BuildContext context, {
    required String language,
    required String translation,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required double width,
    required double height,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected 
                ? const Color(0xFFFFD700) // Gold when selected
                : Colors.white.withOpacity(0.3),
            width: isSelected ? 4 : 2,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isSelected
                ? [
                    const Color(0xFFFFD700).withOpacity(0.3),
                    const Color(0xFF006400).withOpacity(0.5),
                  ]
                : [
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.7),
                  ],
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withOpacity(0.5),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFFFD700) : Colors.white,
              size: 60, // Bigger icon for bigger modals
            ),
            const SizedBox(height: 15),
            Text(
              language,
              style: TextStyle(
                color: isSelected ? const Color(0xFFFFD700) : Colors.white,
                fontSize: 22, // Bigger font
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              translation,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 18, // Bigger font
              ),
            ),
            if (isSelected)
              Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Icon(
                  Icons.check_circle,
                  color: const Color(0xFFFFD700),
                  size: 30,
                ),
              ),
          ],
        ),
      ),
    );
  }
}