import 'package:material_ui/material_ui.dart';

import '../core/app_strings.dart';
import '../widgets/language_picker_sheet.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.badge,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentIcon,
    required this.secondaryIcon,
    required this.statLabel,
    required this.statValue,
    required this.gradientLight,
    required this.gradientDark,
  });

  final String badge;
  final String title;
  final String description;
  final IconData icon;
  final IconData accentIcon;
  final IconData secondaryIcon;
  final String statLabel;
  final String statValue;
  final List<Color> gradientLight;
  final List<Color> gradientDark;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<_OnboardingSlide> _buildSlides(AppStrings s) => <_OnboardingSlide>[
        _OnboardingSlide(
          badge: s.slide1Badge,
          title: s.slide1Title,
          description: s.slide1Desc,
          icon: Icons.water_drop_rounded,
          accentIcon: Icons.cloud_rounded,
          secondaryIcon: Icons.eco_rounded,
          statLabel: s.slide1StatLabel,
          statValue: '85%+',
          gradientLight: const [Color(0xFF177B86), Color(0xFF2EA39D)],
          gradientDark: const [Color(0xFF0E4F56), Color(0xFF1E6E6B)],
        ),
        _OnboardingSlide(
          badge: s.slide2Badge,
          title: s.slide2Title,
          description: s.slide2Desc,
          icon: Icons.calculate_rounded,
          accentIcon: Icons.roofing_rounded,
          secondaryIcon: Icons.storage_rounded,
          statLabel: s.slide2StatLabel,
          statValue: s.slide2StatValue,
          gradientLight: const [Color(0xFF1E6A8F), Color(0xFF2D95B5)],
          gradientDark: const [Color(0xFF12445D), Color(0xFF1D6278)],
        ),
        _OnboardingSlide(
          badge: s.slide3Badge,
          title: s.slide3Title,
          description: s.slide3Desc,
          icon: Icons.menu_book_rounded,
          accentIcon: Icons.history_rounded,
          secondaryIcon: Icons.offline_pin_rounded,
          statLabel: s.slide3StatLabel,
          statValue: s.slide3StatValue,
          gradientLight: const [Color(0xFF2B7A69), Color(0xFF4AA186)],
          gradientDark: const [Color(0xFF1A4E43), Color(0xFF2D6A57)],
        ),
      ];

  static const int _slideCount = 3;

  bool get _isLastPage => _currentPage == _slideCount - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isLastPage) {
      widget.onComplete();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final strings = AppStrings.of(context);
    final slides = _buildSlides(strings);
    final activeSlide = slides[_currentPage];
    final activeColors =
        isDark ? activeSlide.gradientDark : activeSlide.gradientLight;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with brand label, language switcher, and Skip button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 16, 4),
              child: Row(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.water_drop_rounded,
                          size: 18,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        strings.brandName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const LanguageButton(),
                  const SizedBox(width: 4),
                  AnimatedOpacity(
                    opacity: _isLastPage ? 0 : 1,
                    duration: const Duration(milliseconds: 200),
                    child: IgnorePointer(
                      ignoring: _isLastPage,
                      child: TextButton(
                        onPressed: widget.onComplete,
                        style: TextButton.styleFrom(
                          foregroundColor: colors.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                        child: Text(
                          strings.skip,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Slides
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return _SlideContent(slide: slide, isDark: isDark);
                },
              ),
            ),

            // Bottom controls: indicators + Next / Get Started button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated page indicator dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(slides.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 28 : 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? activeColors.first
                              : colors.outlineVariant.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.96, end: 1).animate(animation),
                        child: child,
                      ),
                    ),
                    child: _isLastPage
                        ? SizedBox(
                            key: const ValueKey('get_started_btn'),
                            width: double.infinity,
                            height: 54,
                            child: FilledButton.icon(
                              onPressed: widget.onComplete,
                              style: FilledButton.styleFrom(
                                backgroundColor: activeColors.first,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              icon: const Icon(Icons.arrow_forward_rounded),
                              iconAlignment: IconAlignment.end,
                              label: Text(strings.getStarted),
                            ),
                          )
                        : Row(
                            key: const ValueKey('next_row'),
                            children: [
                              Text(
                                strings.stepOf(_currentPage + 1, slides.length),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              SizedBox(
                                height: 52,
                                child: FilledButton.icon(
                                  onPressed: _nextPage,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: activeColors.first,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 26,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  icon: const Icon(Icons.arrow_forward_rounded),
                                  iconAlignment: IconAlignment.end,
                                  label: Text(strings.next),
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideContent extends StatelessWidget {
  const _SlideContent({
    required this.slide,
    required this.isDark,
  });

  final _OnboardingSlide slide;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final gradient = isDark ? slide.gradientDark : slide.gradientLight;

    return LayoutBuilder(
      builder: (context, constraints) {
        final artSize = (constraints.maxHeight * 0.5).clamp(180.0, 290.0);

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - 24).clamp(0, double.infinity),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Layered illustration card
                Container(
                  height: artSize,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradient,
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.first.withValues(alpha: isDark ? 0.35 : 0.25),
                        blurRadius: 28,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Soft decorative concentric rings
                      Container(
                        width: artSize * 0.78,
                        height: artSize * 0.78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      Container(
                        width: artSize * 0.54,
                        height: artSize * 0.54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                      ),

                      // Hero center icon
                      Icon(
                        slide.icon,
                        size: artSize * 0.3,
                        color: Colors.white,
                      ),

                      // Top-left floating accent icon
                      Positioned(
                        top: 22,
                        left: 22,
                        child: _FloatingBadge(
                          child: Icon(
                            slide.accentIcon,
                            size: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      // Top-right floating stat chip
                      Positioned(
                        top: 22,
                        right: 22,
                        child: _FloatingBadge(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                slide.statLabel,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                slide.statValue,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Bottom-right floating secondary icon
                      Positioned(
                        bottom: 20,
                        right: 24,
                        child: _FloatingBadge(
                          child: Icon(
                            slide.secondaryIcon,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Category pill badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: gradient.first.withValues(alpha: isDark ? 0.25 : 0.12),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    slide.badge,
                    style: TextStyle(
                      color: isDark ? colors.primary : gradient.first,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Title
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),

                const SizedBox(height: 12),

                // Description
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Text(
                    slide.description,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({
    required this.child,
    this.padding = const EdgeInsets.all(10),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.24),
        ),
      ),
      child: child,
    );
  }
}
