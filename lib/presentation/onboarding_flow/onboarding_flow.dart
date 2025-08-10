import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/onboarding_page_widget.dart';
import './widgets/page_indicator_widget.dart';
import './widgets/skip_button_widget.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({Key? key}) : super(key: key);

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;
  final int _totalPages = 3;

  // Mock onboarding data
  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Create Digital Business Cards",
      "description":
          "Design professional digital business cards with your personal and company information. Choose from beautiful templates and customize to match your brand.",
      "imageUrl":
          "https://images.unsplash.com/photo-1586953208448-b95a79798f07?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8YnVzaW5lc3MlMjBjYXJkfGVufDB8fDB8fHww",
    },
    {
      "title": "Share with QR Codes",
      "description":
          "Generate unique QR codes for instant sharing. Simply scan to exchange contact information at networking events, meetings, and conferences.",
      "imageUrl":
          "https://images.unsplash.com/photo-1606868306217-dbf5046868d2?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cXIlMjBjb2RlfGVufDB8fDB8fHww",
    },
    {
      "title": "Manage Your Network",
      "description":
          "Organize and manage all your professional contacts in one place. Search, categorize, and stay connected with your business network effortlessly.",
      "imageUrl":
          "https://images.unsplash.com/photo-1552664730-d307ca884978?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8bmV0d29ya2luZ3xlbnwwfHwwfHx8MA%3D%3D",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });

    // Haptic feedback for page changes
    HapticFeedback.lightImpact();

    // Animation for smooth transitions
    _animationController.forward().then((_) {
      _animationController.reset();
    });
  }

  void _skipOnboarding() {
    HapticFeedback.selectionClick();
    Navigator.pushReplacementNamed(context, '/dashboard-home');
  }

  void _getStarted() {
    HapticFeedback.mediumImpact();
    Navigator.pushReplacementNamed(context, '/business-card-creation');
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _getStarted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Main PageView
            PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _totalPages,
              itemBuilder: (context, index) {
                final data = _onboardingData[index];
                return OnboardingPageWidget(
                  title: data["title"] as String,
                  description: data["description"] as String,
                  imageUrl: data["imageUrl"] as String,
                  isLastPage: index == _totalPages - 1,
                  onGetStarted: _getStarted,
                );
              },
            ),

            // Skip Button
            SkipButtonWidget(onSkip: _skipOnboarding),

            // Page Indicator
            Positioned(
              bottom: 12.h,
              left: 0,
              right: 0,
              child: PageIndicatorWidget(
                currentPage: _currentPage,
                totalPages: _totalPages,
              ),
            ),

            // Navigation Gesture Area (invisible tap areas for easier navigation)
            if (_currentPage < _totalPages - 1) ...[
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _nextPage,
                  child: Container(
                    width: 25.w,
                    height: 20.h,
                    color: Colors.transparent,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
