import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/core/config/firebase/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:gdg_ica/core/depency_injection/service_locator.dart';
import 'package:gdg_ica/core/navigation/app_router.dart';
import 'package:gdg_ica/core/theme/theme.dart';
import 'package:gdg_ica/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:go_router/go_router.dart';


void main() async {

  // SPLASH SCREEN
   WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ENV
  await dotenv.load();

  AppConfig.initialize();
  
  // Service Locator Initialize
  serviceLocatorInit();

  // AUTH BLOC initialize
  final authBloc = getIt<AuthBloc>()..checkAuthStatus();

  //  CREA EL ROUTER
  final appRouter = createRouter(authBloc);

  runApp(
    MultiBlocProvider(
      providers: 
      [
        BlocProvider(create: (context) => getIt<ThemeBloc>()..loadTheme()),
        BlocProvider(create: (context) => authBloc)
        
      ],
      child: MainApp(router: appRouter,),
    ),
  );
}

class MainApp extends StatelessWidget {

   final GoRouter router;
  const MainApp({required this.router, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp.router(
          title: AppConfig.instance.appName,
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          theme: state.themeData,
        );
      },
    );
  }
}
