import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'config/game_theme.dart';
import 'providers/virtual_walking_provider.dart';
import 'screens/main_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize notifications
  await NotificationService().initialize();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => VirtualWalkingProvider()),
      ],
      child: MaterialApp(
        title: 'Step2Win',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: GameColors.primaryEnergy,
            brightness: Brightness.light,
            primary: GameColors.primaryEnergy,
            secondary: GameColors.powerAccent,
            surface: GameColors.background,
          ),
          scaffoldBackgroundColor: GameColors.background,

          // Typography - Poppins
          textTheme: GoogleFonts.poppinsTextTheme(),

          // AppBar - Glass HUD Style
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: GameColors.textPrimary),
            titleTextStyle: GoogleFonts.poppins(
              color: GameColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Elevated Buttons - Game Action Buttons
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: GameColors.primaryEnergy,
              elevation: 0,
              shadowColor: GameColors.primaryEnergy.withOpacity(0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GameBorderRadius.md),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: GameSpacing.lg,
                vertical: GameSpacing.md,
              ),
              textStyle: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // Cards - Glassmorphism
          cardTheme: CardThemeData(
            color: GameColors.cardBackground,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(GameBorderRadius.xl),
              side: BorderSide(color: GameColors.borderLight, width: 1.5),
            ),
            margin: const EdgeInsets.symmetric(
              horizontal: GameSpacing.md,
              vertical: GameSpacing.sm,
            ),
          ),

          // Input Fields
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(GameBorderRadius.md),
              borderSide: const BorderSide(
                color: GameColors.borderLight,
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(GameBorderRadius.md),
              borderSide: const BorderSide(
                color: GameColors.borderLight,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(GameBorderRadius.md),
              borderSide: const BorderSide(
                color: GameColors.primaryEnergy,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: GameSpacing.md,
              vertical: GameSpacing.md,
            ),
          ),
        ),
        home: const MainScreen(),
      ),
    );
  }
}
