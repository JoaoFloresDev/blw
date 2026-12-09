import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../l10n/app_localizations.dart';
import '../services/analytics_service.dart';
import '../services/storage_service.dart';
import '../services/interruption_schedule.dart';
import '../widgets/paywall_view.dart';
import '../services/screen_view_observer.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // MARK: - Constants
  /// Stable ids of the onboarding pages, in order. Analytics logs them as
  /// `step_id` so the funnel stays readable when pages are added or removed.
  /// At most 3 pages (lab rule), then the closable paywall slides in. The
  /// safety guidance lives in context (Tips + each food's safety card), not
  /// in the onboarding.
  static const List<String> _stepIds = ['foods', 'recipes', 'log'];
  static int get _featurePageCount => _stepIds.length;

  // MARK: - Properties
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // MARK: - Lifecycle
  @override
  void initState() {
    super.initState();
    AnalyticsService.onboardingStepViewed(0, _stepIds.first);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // MARK: - Actions
  void _nextPage() {
    if (_currentPage < _featurePageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _openPaywall();
    }
  }

  /// Horizontal slide with the native iOS feel — fast start, long gentle
  /// deceleration (Cupertino's linearToEaseOut) and a soft parallax on the
  /// screen underneath — but without the Cupertino edge shadow, which reads
  /// as a dark band between two identical green screens.
  static Route<T> _slideRoute<T>(WidgetBuilder builder, {String? name}) {
    return PageRouteBuilder<T>(
      // Named so the screen_view observer can report it.
      settings: RouteSettings(name: name),
      // Non-opaque so the widgets BENEATH stay mounted while this route is on
      // top — the pre-warmed home under the paywall depends on it (an opaque
      // route lets the framework unmount everything underneath).
      opaque: false,
      transitionDuration: const Duration(milliseconds: 700),
      reverseTransitionDuration: const Duration(milliseconds: 650),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideIn =
            Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.linearToEaseOut,
                reverseCurve: Curves.easeInToLinear,
              ),
            );
        // When another _slideRoute is pushed on top, drift left underneath.
        final slideUnder =
            Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(-0.3, 0),
            ).animate(
              CurvedAnimation(
                parent: secondaryAnimation,
                curve: Curves.linearToEaseOut,
                reverseCurve: Curves.easeInToLinear,
              ),
            );
        return SlideTransition(
          position: slideUnder,
          child: SlideTransition(position: slideIn, child: child),
        );
      },
    );
  }

  void _openPaywall() {
    // Reaching the paywall means the onboarding is done for good: persist it
    // NOW, not on paywall close. Killing the app on the paywall must not
    // replay the onboarding on the next launch (BLW analytics 08/12/2026:
    // 79 of 318 people saw it twice). The root reads this flag only at
    // launch, so writing it here does not pull the paywall away.
    StorageService.setOnboardingComplete();
    InterruptionCoordinator.instance.markShown(Interruption.onboardingPaywall);
    Navigator.of(context).push(
      _slideRoute(
        name: ScreenNames.paywall,
        (routeContext) => Scaffold(
          backgroundColor: const Color(0xFF1B9A43),
          body: PaywallView(
            isOnboarding: true,
            source: 'onboarding',
            onClose: () => _closePaywall(routeContext),
          ),
        ),
      ),
    );
    // Pre-warm the home: once the entry transition settles, swap the wrapper
    // BENEATH the paywall to the home (invisible, fully built). Closing
    // then just pops — the paywall slides away revealing a warm home, with
    // none of the first-build jank that made the exit stutter.
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) widget.onComplete();
    });
  }

  /// Paywall close = reverse horizontal slide revealing the pre-built home.
  void _closePaywall(BuildContext routeContext) {
    Navigator.of(routeContext).pop();
    AnalyticsService.onboardingCompleted();
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final pages = [
      _OnboardingPageData(
        icon: CupertinoIcons.leaf_arrow_circlepath,
        image: 'assets/images/onb2.png',
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
      ),
      _OnboardingPageData(
        icon: CupertinoIcons.book_fill,
        image: 'assets/images/onb_recipes.png',
        title: l10n.onboardingTitleRecipes,
        description: l10n.onboardingDescRecipes,
      ),
      _OnboardingPageData(
        icon: CupertinoIcons.camera_fill,
        image: 'assets/images/onb3.png',
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1FA047),
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          AnalyticsService.onboardingStepViewed(index, _stepIds[index]);
          setState(() => _currentPage = index);
        },
        itemCount: pages.length,
        itemBuilder: (context, index) {
          return _OnboardingFeaturePage(
            key: ValueKey(index),
            data: pages[index],
            pageIndex: index,
            pageCount: _featurePageCount,
            onNext: _nextPage,
            l10n: l10n,
          );
        },
      ),
    );
  }
}

// MARK: - Feature page (AppLock style, green palette)

class _OnboardingFeaturePage extends StatefulWidget {
  final _OnboardingPageData data;
  final int pageIndex;
  final int pageCount;
  final VoidCallback onNext;
  final AppLocalizations l10n;

  const _OnboardingFeaturePage({
    super.key,
    required this.data,
    required this.pageIndex,
    required this.pageCount,
    required this.onNext,
    required this.l10n,
  });

  @override
  State<_OnboardingFeaturePage> createState() => _OnboardingFeaturePageState();
}

class _OnboardingFeaturePageState extends State<_OnboardingFeaturePage>
    with TickerProviderStateMixin {
  // MARK: - Animation State
  bool _showIcon = false;
  bool _showTitle = false;
  bool _showDescription = false;
  bool _showButton = false;
  bool _isButtonPressed = false;

  late final AnimationController _pulseController;

  // MARK: - Lifecycle
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _startEntrance();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startEntrance() {
    _stagger(0, () => _showIcon = true);
    _stagger(120, () => _showTitle = true);
    _stagger(240, () => _showDescription = true);
    _stagger(400, () => _showButton = true);
  }

  void _stagger(int ms, VoidCallback apply) {
    Future.delayed(Duration(milliseconds: ms), () {
      if (!mounted) return;
      setState(apply);
    });
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3FD168), Color(0xFF2BB554), Color(0xFF1B9A43)],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 44),
            Expanded(child: _buildContent()),
            _buildButton(),
            const SizedBox(height: 20),
            _buildIndicator(),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  // MARK: - Subviews
  Widget _buildContent() {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: _buildContentColumn(),
        ),
      ),
    );
  }

  Widget _buildContentColumn() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildIcon(),
        const SizedBox(height: 44),
        AnimatedSlide(
          offset: _showTitle ? Offset.zero : const Offset(0, 0.15),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _showTitle ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Text(
              widget.data.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        AnimatedSlide(
          offset: _showDescription ? Offset.zero : const Offset(0, 0.15),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _showDescription ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Text(
              widget.data.description,
              textAlign: TextAlign.center,
              // w600 at full white + a soft black shadow: João (09/12/2026)
              // found the w400 / 92% subtitle hard to read on the green.
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.4,
                letterSpacing: -0.2,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildIcon() {
    const outer = 196.0;
    const inner = 164.0;
    return AnimatedOpacity(
      opacity: _showIcon ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: AnimatedSlide(
        offset: _showIcon ? Offset.zero : const Offset(0, 0.12),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1.0, end: 1.07).animate(
            CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: outer,
                height: outer,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.13),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: inner,
                height: inner,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                ),
              ),
              if (widget.data.image != null)
                Image.asset(
                  widget.data.image!,
                  width: 188,
                  height: 188,
                  fit: BoxFit.contain,
                )
              else
                Icon(widget.data.icon, size: 58, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  /// The last page leads to the paywall, so it reads "Continuar" with no
  /// "next page" chevron.
  bool get _isLastPage => widget.pageIndex == widget.pageCount - 1;

  Widget _buildButton() {
    return AnimatedOpacity(
      opacity: _showButton ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isButtonPressed = true),
          onTapUp: (_) => setState(() => _isButtonPressed = false),
          onTapCancel: () => setState(() => _isButtonPressed = false),
          onTap: widget.onNext,
          child: Semantics(
            identifier: 'onboarding.next',
            button: true,
            child: AnimatedScale(
              scale: _isButtonPressed ? 0.95 : 1.0,
              duration: const Duration(milliseconds: 150),
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        _isLastPage
                            ? widget.l10n.continueButton
                            : widget.l10n.next,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF1B9A43),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    if (!_isLastPage) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        CupertinoIcons.chevron_right,
                        color: Color(0xFF1B9A43),
                        size: 18,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.pageCount, (i) {
        final isActive = widget.pageIndex == i;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 26 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? Colors.white
                : Colors.white.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// MARK: - Model

class _OnboardingPageData {
  final IconData icon;
  final String? image;
  final String title;
  final String description;

  _OnboardingPageData({
    required this.icon,
    this.image,
    required this.title,
    required this.description,
  });
}
