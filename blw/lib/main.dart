import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_navigator.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'providers/food_log_provider.dart';
import 'providers/premium_provider.dart';
import 'services/analytics_service.dart';
import 'services/screen_view_observer.dart';
import 'services/storage_service.dart';
import 'services/app_opens_service.dart';
import 'services/crash_reporting.dart';
import 'services/review_prompt.dart';
import 'screens/foods_screen.dart';
import 'screens/food_log_screen.dart';
import 'screens/gallery_screen.dart';
import 'screens/onboarding_screen.dart';
import 'feature_poll/feature_poll.dart';
import 'feature_poll/blw_feature_poll.dart';
import 'services/interruption_schedule.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (_) {
    // Analytics must never block app startup (e.g. offline first launch).
  }

  await CrashReporting.configure();

  await _configureReviewPrompt();

  // Suggestion box: analytics hook + the outbox flush of anything an earlier open queued.
  FeaturePollService.instance.onEvent = AnalyticsService.log;
  try {
    await FeaturePollService.instance.startSession();
  } catch (_) {
    // The suggestion box must never block app startup.
  }

  // Lock orientation to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

/// Wires the native review prompt to analytics, and carries over the
/// launch-era "review already requested" flag (a bool with no timestamp) as a
/// request made now — the reading the old gate gave it — so those users are
/// not asked again right after updating.
Future<void> _configureReviewPrompt() async {
  ReviewPrompt.instance.onEvent = (name, params) {
    if (name == 'review_prompt_requested') {
      AnalyticsService.reviewPromptRequested('${params['trigger']}');
    }
  };
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('review_requested') ?? false) {
      if (prefs.getInt('gate.lastShownMs') == null) {
        await prefs.setInt(
            'gate.lastShownMs', DateTime.now().millisecondsSinceEpoch);
      }
      await prefs.remove('review_requested');
    }
  } catch (_) {
    // Review bookkeeping must never block app startup.
  }
}

// App Colors - Elegant iOS palette
class AppColors {
  static const Color primary = Color(0xFF34C759); // iOS green
  static const Color primaryLight = Color(0xFFE8F8EB);
  static const Color secondary = Color(0xFFFF9500); // iOS orange
  static const Color background = Color(0xFFF2F2F7); // iOS system gray 6
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color separator = Color(0xFFC6C6C8);
  static const Color destructive = Color(0xFFFF3B30);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FoodLogProvider()),
        ChangeNotifierProvider(create: (_) => PremiumProvider()),
      ],
      child: MaterialApp(
        title: 'BLW App',
        navigatorKey: AppNavigator.key,
        // Single screen_view emitter: every product screen is pushed with a
        // stable route name (ScreenNames) and this observer logs it.
        navigatorObservers: [ScreenViewObserver()],
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light, // Force light mode only
        builder: (context, child) {
          // Disable dynamic font scaling - use fixed text size
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.noScaling,
            ),
            child: child!,
          );
        },
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: (deviceLocale, supported) {
          // Match by language code so any region (en-GB, es-AR, pt-PT...)
          // resolves to the right translation; fall back to English.
          if (deviceLocale != null) {
            for (final l in supported) {
              if (l.languageCode == deviceLocale.languageCode) return l;
            }
          }
          return const Locale('en', 'US');
        },
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            brightness: Brightness.light,
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            surface: AppColors.cardBackground,
            error: AppColors.destructive,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.textPrimary,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
            ),
          ),
          cardTheme: CardThemeData(
            color: AppColors.cardBackground,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: EdgeInsets.zero,
          ),
          dividerTheme: const DividerThemeData(
            color: AppColors.separator,
            thickness: 0.5,
            space: 0,
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
              color: AppColors.textPrimary,
            ),
            headlineMedium: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
              color: AppColors.textPrimary,
            ),
            titleLarge: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
              color: AppColors.textPrimary,
            ),
            titleMedium: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
              color: AppColors.textPrimary,
            ),
            bodyLarge: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.normal,
              letterSpacing: -0.4,
              color: AppColors.textPrimary,
            ),
            bodyMedium: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.normal,
              letterSpacing: -0.2,
              color: AppColors.textPrimary,
            ),
            bodySmall: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.normal,
              letterSpacing: -0.1,
              color: AppColors.textSecondary,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.4,
              ),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary, width: 1.5),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.4,
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: AppColors.cardBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            hintStyle: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 17,
              letterSpacing: -0.4,
            ),
          ),
          chipTheme: ChipThemeData(
            backgroundColor: AppColors.cardBackground,
            selectedColor: AppColors.primaryLight,
            labelStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            side: const BorderSide(color: AppColors.separator),
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textSecondary,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedLabelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          cupertinoOverrideTheme: const CupertinoThemeData(
            primaryColor: AppColors.primary,
            barBackgroundColor: Color(0xF0F9F9F9),
            scaffoldBackgroundColor: AppColors.background,
          ),
        ),
        home: const AppWrapper(),
      ),
    );
  }
}

class AppWrapper extends StatefulWidget {
  const AppWrapper({super.key});

  @override
  State<AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends State<AppWrapper> {
  bool _isLoading = true;
  bool _showOnboarding = false;

  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    final isOnboardingComplete = await StorageService.isOnboardingComplete();

    // Increment app opens counter; the interruption schedule keys off it.
    final open = await AppOpensService.incrementAndGetOpens();
    if (!mounted) return;
    final premium = context.read<PremiumProvider>();
    await InterruptionCoordinator.instance.startLaunch(
      open: open,
      onboardingDone: isOnboardingComplete,
      isPremium: () => premium.isPremium,
    );

    if (!mounted) return;

    setState(() {
      _showOnboarding = !isOnboardingComplete;
      _isLoading = false;
    });

    // Nothing is shown here: what may appear by itself, and on which open,
    // lives in InterruptionSchedule (the review only at the aha moment).
  }

  void _onOnboardingComplete() {
    setState(() {
      _showOnboarding = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CupertinoActivityIndicator(radius: 14),
        ),
      );
    }

    if (_showOnboarding) {
      return OnboardingScreen(onComplete: _onOnboardingComplete);
    }

    return const MainTabScreen();
  }
}

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  /// Tab index -> screen_name. Same strings the tab_viewed param uses, so the
  /// two events stay comparable.
  static const List<String> _tabScreens = [
    ScreenNames.diary,
    ScreenNames.foods,
    ScreenNames.gallery,
  ];

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // The tabs are an IndexedStack, so the navigator never sees a tab change:
    // the first tab is reported here and every switch below. The onboarding
    // paywall pre-warms these tabs underneath itself, so this can run while
    // another route is on top — then the tab is only remembered, and the pop
    // that reveals it logs the screen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final name = _tabScreens[_selectedIndex];
      if (ModalRoute.of(context)?.isCurrent ?? true) {
        ScreenViewObserver.tabBecameVisible(name);
      } else {
        ScreenViewObserver.setVisibleTab(name);
      }
      _checkOpenModal();
    });
    InterruptionCoordinator.instance.openTick.addListener(_checkOpenModal);
  }

  @override
  void dispose() {
    InterruptionCoordinator.instance.openTick.removeListener(_checkOpenModal);
    super.dispose();
  }

  /// The 5th-open suggestion modal, over the Diário only (InterruptionSchedule decides).
  void _checkOpenModal() {
    if (!mounted || _selectedIndex != 0) return;
    maybeShowBlwOpenModal(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          FoodLogScreen(),
          FoodsScreen(),
          GalleryScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, 'assets/images/tab_diary.png', l10n.diaryTab),
                _buildNavItem(1, 'assets/images/tab_foods.png', l10n.foods),
                _buildNavItem(2, 'assets/images/tab_gallery.png', l10n.gallery),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String assetPath, String label) {
    final isSelected = _selectedIndex == index;
    final image = Image.asset(
      assetPath,
      width: 30,
      height: 30,
      fit: BoxFit.contain,
    );
    return GestureDetector(
      onTap: () {
        if (index != _selectedIndex) {
          AnalyticsService.tabViewed(_tabScreens[index]);
          ScreenViewObserver.tabBecameVisible(_tabScreens[index]);
        }
        setState(() => _selectedIndex = index);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.0 : 0.9,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: isSelected
                  ? image
                  : Opacity(
                      opacity: 0.55,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.matrix(<double>[
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0.2126, 0.7152, 0.0722, 0, 0,
                          0, 0, 0, 1, 0,
                        ]),
                        child: image,
                      ),
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
