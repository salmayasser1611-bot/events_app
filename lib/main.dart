import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:events_app/Home/add_event/add_event.dart';
import 'package:events_app/Home/home%20screen.dart';
import 'package:events_app/auth/log_in/log_in_screen.dart';
import 'package:events_app/auth/register/register_screen.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/language_provider.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/providers/user_provider.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:events_app/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'generated/l10n.dart';
import 'providers/language_provider.dart';

void main()async {
  runApp(
    WidgetsFlutterBinding.ensureInitialized() as Widget);
    await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseFirestore.instance.disableNetwork();
      MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (context)=>LanguageProvider(),),
      ChangeNotifierProvider(
          create: (context)=>ThemeProvider()),
      ChangeNotifierProvider(create:  (context) => EventListProvider(),),
      ChangeNotifierProvider(create: (context) => UserProvider(),)
    ],
      child: MyApp()
      );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<LanguageProvider>(context);
    var themeProvider=Provider.of<ThemeProvider>(context);
    return MaterialApp(
      initialRoute: AppRoutes.logInScreen,
      routes:{
        AppRoutes.logInScreen:(context)=>LogInScreen(),
        AppRoutes.homeScreenRoute:(context)=>HomeScreen(),
        AppRoutes.registerScreen:(context)=>RegisterScreen(),
        AppRoutes.addEventScreen:(context)=>AddEvent()
      },
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates:
      [S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,

    );
  }

}