import 'package:flutter/material.dart';

void main() {
  runApp(const WalkthroughApp());
}

class WalkthroughApp extends StatelessWidget {
  const WalkthroughApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const WalkthroughScreen(),
    );
  }
}

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  State<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends State<WalkthroughScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<_SlideData> slides = const [
    _SlideData(
      image: "assets/images/yantra.jpeg",
      title: "Yantra Simulator",
      description:
          "Get accurate dimensions of the Yantra based on your current location.",
    ),
    _SlideData(
      image: "assets/images/museum.jpg",
      title: "Digital Museum",
      description: "Explore the Instruments around India with 3d Models.",
    ),
    _SlideData(
      image: "assets/images/celestial.jpg",
      title: "Celestial forecasting",
      description: "Stay updated with the latest astronomical event.",
    ),
    _SlideData(
      image: "assets/images/mobile_yantra.jpg",
      title: "Mobile as a Yantra",
      description:
          "Use Your mobile as a yantra to experience the beauty of Indian Science",
    ),
  ];

  void _next() {
    if (_currentIndex < slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  void _skip() {
    _pageController.jumpToPage(slides.length - 1);
  }

  void _finish() {
    debugPrint("Walkthrough Completed!");
    // TODO: Navigate to your next screen here.
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A1A), Color(0xFF000000)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          PageView.builder(
            controller: _pageController,
            itemCount: slides.length,
            onPageChanged: (i) => setState(() => _currentIndex = i),
            itemBuilder: (_, i) {
              final slide = slides[i];

              return Column(
                children: [
                  const SizedBox(height: 110),

                  // Main card
                  Container(
                    width: size.width * 0.82,
                    height: 520,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.45),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                          spreadRadius: -18,
                        )
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Image
                        SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(40),
                              topRight: Radius.circular(40),
                            ),
                            child: Image.asset(
                              slide.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Title
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            slide.title,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              color: Color(0xFF2D2D2D),
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Description
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            slide.description,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              color: Color(0xFF626262),
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ),

                        const Spacer(),

                        // NEXT / START Button
                        GestureDetector(
                          onTap: _next,
                          child: Container(
                            width: 220,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              gradient: const LinearGradient(
                                begin: Alignment(0.2, 0.0),
                                end: Alignment(0.75, 0.45),
                                colors: [
                                  Color(0xFF4195E3),
                                  Color(0xFF373597),
                                ],
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x7F14426B),
                                  blurRadius: 27,
                                  offset: Offset(0, 16),
                                  spreadRadius: -16,
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _currentIndex == slides.length - 1
                                      ? "START"
                                      : "NEXT",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // SKIP
                        GestureDetector(
                          onTap: _skip,
                          child: const Text(
                            "SKIP",
                            style: TextStyle(
                              color: Color(0xFF4195E3),
                              fontSize: 14,
                              letterSpacing: 2,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),

          // Dots
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                slides.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  height: 8,
                  width: _currentIndex == i ? 18 : 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == i
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Slide model
class _SlideData {
  final String image;
  final String title;
  final String description;

  const _SlideData({
    required this.image,
    required this.title,
    required this.description,
  });
}
