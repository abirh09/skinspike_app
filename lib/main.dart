import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:skinspike_app/utils/colors.dart';
import 'providers/theme_provider.dart';
import 'providers/market_provider.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => MarketProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'SkinSpike',
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light().copyWith(
              primaryColor: CustomColors.primaryColor,
              colorScheme: ColorScheme.fromSeed(seedColor: CustomColors.primaryColor!, brightness: Brightness.light),
              textTheme: GoogleFonts.nunitoTextTheme(ThemeData.dark().textTheme),
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 0),
              cardTheme: CardThemeData(elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: CustomColors.primaryColor,
              colorScheme: ColorScheme.fromSeed(seedColor: CustomColors.primaryColor!, brightness: Brightness.dark),
              textTheme: GoogleFonts.nunitoTextTheme(ThemeData.dark().textTheme),
              scaffoldBackgroundColor: CustomColors.darkBackground,
              appBarTheme: const AppBarTheme(backgroundColor: CustomColors.darkCardColor, foregroundColor: Colors.white, elevation: 0),
              cardTheme: CardThemeData(
                elevation: 2,
                color: CustomColors.darkCardColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            themeMode: themeProvider.themeMode,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
