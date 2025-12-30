import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalMaterialLocalizations, GlobalWidgetsLocalizations, GlobalCupertinoLocalizations;
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/screens/index.dart';
import 'package:hatimcleany/services/index.dart';
import 'package:hatimcleany/widgets/index.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

// Global key to rebuild app when language changes
final GlobalKey<_MyAppState> myAppKey = GlobalKey<_MyAppState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize services
  await LocalStorageService().initialize();
  await SupabaseService().initialize();
  
  // Register services with GetIt for dependency injection
  getIt.registerSingleton<SupabaseService>(SupabaseService());
  getIt.registerSingleton<LocalStorageService>(LocalStorageService());
  
  runApp(MyApp(key: myAppKey));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _currentLocale;

  @override
  void initState() {
    super.initState();
    _currentLocale = const Locale('ar'); // Initialize with default Arabic
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final language = await LocalStorageService().getLanguage();
    setState(() {
      _currentLocale = Locale(language);
    });
  }

  void changeLanguage(String languageCode) async {
    await LocalStorageService().setLanguage(languageCode);
    setState(() {
      _currentLocale = Locale(languageCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(
            supabaseService: getIt<SupabaseService>(),
          )..add(const AuthCheckStatusEvent()),
        ),
        BlocProvider(
          create: (context) => ServiceBloc(
            supabaseService: getIt<SupabaseService>(),
          ),
        ),
        BlocProvider(
          create: (context) => BookingBloc(
            supabaseService: getIt<SupabaseService>(),
          ),
        ),
        BlocProvider(
          create: (context) => ReviewBloc(
            supabaseService: getIt<SupabaseService>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Hatim Cleaners',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        locale: _currentLocale,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ar'),
        ],
        debugShowCheckedModeBanner: false,
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthInitial) {
              return const SplashScreen();
            } else if (state is AuthAuthenticated) {
              return _buildHomeWithPrivacyPolicy(context);
            } else {
              // Check if new user needs to accept privacy policy
              return _buildLoginWithPrivacyPolicy(context);
            }
          },
        ),
        onGenerateRoute: _generateRoute,
      ),
    );
  }

  Widget _buildLoginWithPrivacyPolicy(BuildContext context) {
    return FutureBuilder<bool>(
      future: LocalStorageService().hasAcceptedPrivacyPolicy(),
      builder: (context, snapshot) {
        // If already accepted, just show the login screen
        if (snapshot.data == true) {
          return const LoginScreen();
        }

        // If not accepted yet, show the privacy policy dialog on top of login
        return Scaffold(
          body: Stack(
            children: [
              const LoginScreen(),
              Dialog(
                child: PrivacyPolicyDialog(
                  onAccept: () async {
                    await LocalStorageService()
                        .setPrivacyPolicyAccepted(true);
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHomeWithPrivacyPolicy(BuildContext context) {
    return FutureBuilder<bool>(
      future: LocalStorageService().hasAcceptedPrivacyPolicy(),
      builder: (context, snapshot) {
        // If still loading, show main shell
        if (!snapshot.hasData) {
          return const MainShell();
        }
        
        // If already accepted, just show the main shell
        if (snapshot.data == true) {
          return const MainShell();
        }

        // If not accepted yet, show the privacy policy dialog
        return Scaffold(
          body: Stack(
            children: [
              const MainShell(),
              Dialog(
                child: PrivacyPolicyDialog(
                  onAccept: () async {
                    await LocalStorageService()
                        .setPrivacyPolicyAccepted(true);
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  onDecline: () {
                    context.read<AuthBloc>().add(const AuthSignOutEvent());
                    Navigator.of(context).pushReplacementNamed('/login');
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Route<dynamic> _generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/home':
      case '/':
        return MaterialPageRoute(builder: (_) => const MainShell());
      case '/service-details':
        final service = settings.arguments as CleaningService;
        return MaterialPageRoute(
          builder: (_) => ServiceDetailsScreen(service: service),
        );
      case '/booking':
        final service = settings.arguments as CleaningService;
        return MaterialPageRoute(
          builder: (_) => BookingScreen(service: service),
        );
      case '/order-history':
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
      case '/reviews':
        final serviceId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ReviewsScreen(serviceId: serviceId),
        );
      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => const MainShell());
    }
  }
}
