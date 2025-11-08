import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Onboarding page data
  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Lightning',
      subtitle: 'speed delivery',
      images: [
        'assets/images/mouve7.svg',
        'assets/images/mouve8.svg',
      ],
    ),
    OnboardingPage(
      title: 'Get easy',
      subtitle: 'access to all over',
      images: [
        'assets/images/mouve9.svg',
        'assets/images/mouve10.svg',
      ],
    ),
    OnboardingPage(
      title: 'Get easy',
      subtitle: 'access to agents',
      images: ['assets/images/mouve11.svg'],
      isLastPage: true,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Page view
            PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (page) => setState(() => _currentPage = page),
              itemBuilder: (context, index) => _PageContent(
                page: _pages[index],
                pageIndex: index,
              ),
            ),

            // Bottom navigation
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: _BottomNavigation(
                currentPage: _currentPage,
                totalPages: _pages.length,
                onSkip: _completeOnboarding,
                onNext: _handleNextPage,
                onComplete: _completeOnboarding,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleNextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _completeOnboarding() {
    Navigator.pushReplacementNamed(context, '/user-selection');
  }
}

// ============================================================================
// Data Model
// ============================================================================

class OnboardingPage {
  final String title;
  final String subtitle;
  final List<String> images;
  final bool isLastPage;

  const OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.images,
    this.isLastPage = false,
  });
}

// ============================================================================
// Page Content Widget
// ============================================================================

class _PageContent extends StatelessWidget {
  final OnboardingPage page;
  final int pageIndex;

  const _PageContent({
    required this.page,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image section - 60% of screen
        Expanded(
          flex: 6,
          child: _ImageSection(
            images: page.images,
            pageIndex: pageIndex,
          ),
        ),

        // Content section - 40% of screen
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _TextContent(title: page.title, subtitle: page.subtitle),
                const SizedBox(height: 24),
                _PageIndicators(currentPage: pageIndex),
                const Spacer(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// Image Section Widget
// ============================================================================

class _ImageSection extends StatelessWidget {
  final List<String> images;
  final int pageIndex;

  const _ImageSection({
    required this.images,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return _buildPlaceholder(Icons.image);
    }

    if (images.length == 1) {
      return _SingleImage(imagePath: images[0]);
    }

    return _DualImages(
      topImage: images[0],
      bottomImage: images[1],
      pageIndex: pageIndex,
    );
  }

  Widget _buildPlaceholder(IconData icon) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 60, color: Colors.blue.shade300),
      ),
    );
  }
}

// ============================================================================
// Single Image Widget
// ============================================================================

class _SingleImage extends StatelessWidget {
  final String imagePath;

  const _SingleImage({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SvgPicture.asset(
        imagePath,
        fit: BoxFit.contain,
        placeholderBuilder: (_) => _buildPlaceholder(Icons.support_agent),
      ),
    );
  }

  Widget _buildPlaceholder(IconData icon) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 60, color: Colors.blue.shade300),
      ),
    );
  }
}

// ============================================================================
// Dual Images Widget
// ============================================================================

class _DualImages extends StatelessWidget {
  final String topImage;
  final String bottomImage;
  final int pageIndex;

  const _DualImages({
    required this.topImage,
    required this.bottomImage,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    // Reduced scale for mouve8 and mouve10
    final bool isPage0 = pageIndex == 0;
    final bool isPage1 = pageIndex == 1;
    
    final double topScale = isPage0 ? 0.75 : 1.0;
    final double bottomScale = (isPage0 || isPage1) ? 0.65 : 1.0;

    return Column(
      children: [
        // Top image - 45% of image section
        Expanded(
          flex: 45,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Transform.scale(
              scale: topScale,
              child: SvgPicture.asset(
                topImage,
                fit: BoxFit.contain,
                placeholderBuilder: (_) => _buildPlaceholder(Icons.rocket_launch),
              ),
            ),
          ),
        ),

        // Bottom image - 45% of image section
        Expanded(
          flex: 45,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Transform.scale(
              scale: bottomScale,
              child: SvgPicture.asset(
                bottomImage,
                fit: BoxFit.contain,
                placeholderBuilder: (_) => _buildPlaceholder(Icons.local_shipping),
              ),
            ),
          ),
        ),

        // Spacer - 10% of image section
        const Spacer(flex: 10),
      ],
    );
  }

  Widget _buildPlaceholder(IconData icon) {
    return Center(
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 50, color: Colors.blue.shade300),
      ),
    );
  }
}

// ============================================================================
// Text Content Widget
// ============================================================================

class _TextContent extends StatelessWidget {
  final String title;
  final String subtitle;

  const _TextContent({
    required this.title,
    required this.subtitle,
  });

  static const TextStyle _titleStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w400,
    color: Colors.black87,
    fontFamily: 'ABeeZee',
    fontStyle: FontStyle.italic,
  );

  static const TextStyle _subtitleStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w400,
    color: Colors.black54,
    fontFamily: 'ABeeZee',
    fontStyle: FontStyle.italic,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: _titleStyle),
        const SizedBox(height: 8),
        Text(subtitle, style: _subtitleStyle),
      ],
    );
  }
}

// ============================================================================
// Page Indicators Widget
// ============================================================================

class _PageIndicators extends StatelessWidget {
  final int currentPage;

  const _PageIndicators({required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.only(right: index == 2 ? 0 : 8),
          width: currentPage == index ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            shape: currentPage == index ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: currentPage == index ? BorderRadius.circular(4) : null,
            color: currentPage == index ? Colors.black87 : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// Bottom Navigation Widget
// ============================================================================

class _BottomNavigation extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onSkip;
  final VoidCallback onNext;
  final VoidCallback onComplete;

  const _BottomNavigation({
    required this.currentPage,
    required this.totalPages,
    required this.onSkip,
    required this.onNext,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentPage == totalPages - 1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Skip button (visible on all pages except last)
          if (!isLastPage)
            TextButton(
              onPressed: onSkip,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          else
            const SizedBox(width: 60),

          // Next/Complete button
          _CircularButton(
            icon: isLastPage ? Icons.check : Icons.arrow_forward,
            onPressed: isLastPage ? onComplete : onNext,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// Circular Button Widget
// ============================================================================

class _CircularButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _CircularButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}