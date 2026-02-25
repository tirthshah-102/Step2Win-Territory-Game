import 'package:flutter/material.dart';

/// 🎮 Step2Win - Modern Light Game Theme
/// Premium strategy game aesthetic with glassmorphism and competitive design

class GameColors {
  // Primary Energy - Electric Indigo
  static const Color primaryEnergy = Color(0xFF4F46E5);

  // Power Accent - Neon Coral
  static const Color powerAccent = Color(0xFFFF4D6D);

  // Victory - Emerald Glow
  static const Color victory = Color(0xFF10B981);

  // Shield - Ice Blue
  static const Color shield = Color(0xFF00C2FF);

  // Warning - Amber Gold
  static const Color warning = Color(0xFFFBBF24);

  // Background - Frost White
  static const Color background = Color(0xFFF9FAFB);

  // Card Background - Glass White
  static const Color cardBackground = Color(0xFFFAFBFC);

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textAccent = Color(0xFF4F46E5);

  // Borders
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color borderMedium = Color(0xFFD1D5DB);

  // Map Territory Colors
  static Color territoryIndigo = const Color(0xFF4F46E5).withOpacity(0.25);
  static Color territoryCoral = const Color(0xFFFF4D6D).withOpacity(0.25);
  static Color territoryEmerald = const Color(0xFF10B981).withOpacity(0.25);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient powerGradient = LinearGradient(
    colors: [Color(0xFFFF4D6D), Color(0xFFFF6B9D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient victoryGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient shieldGradient = LinearGradient(
    colors: [Color(0xFF00C2FF), Color(0xFF0EA5E9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFFFF4D6D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF9FAFB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class GameStyles {
  // Glassmorphism Effects
  static BoxDecoration glassCard({
    Color? borderColor,
    double borderWidth = 1.5,
    List<Color>? gradientColors,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors:
            gradientColors ??
            [Colors.white.withOpacity(0.7), Colors.white.withOpacity(0.5)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: borderColor ?? GameColors.borderLight,
        width: borderWidth,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: Colors.white.withOpacity(0.8),
          blurRadius: 20,
          offset: const Offset(-4, -4),
        ),
      ],
    );
  }

  static BoxDecoration premiumCard({
    required Gradient gradient,
    Color? glowColor,
  }) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: glowColor ?? GameColors.primaryEnergy.withOpacity(0.3),
          blurRadius: 20,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration mapOverlay() {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.white.withOpacity(0.8), Colors.white.withOpacity(0.6)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: GameColors.primaryEnergy.withOpacity(0.2),
        width: 2,
      ),
    );
  }

  // Animated Button Style
  static BoxDecoration actionButton({
    required Gradient gradient,
    Color? glowColor,
  }) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: glowColor ?? GameColors.primaryEnergy.withOpacity(0.4),
          blurRadius: 16,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // XP Progress Bar
  static BoxDecoration xpBar() {
    return BoxDecoration(
      gradient: GameColors.primaryGradient,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: GameColors.primaryEnergy.withOpacity(0.4),
          blurRadius: 12,
          spreadRadius: 1,
        ),
      ],
    );
  }

  // Shield Ring
  static BoxDecoration shieldRing() {
    return BoxDecoration(
      shape: BoxShape.circle,
      gradient: GameColors.shieldGradient,
      boxShadow: [
        BoxShadow(
          color: GameColors.shield.withOpacity(0.5),
          blurRadius: 20,
          spreadRadius: 3,
        ),
      ],
    );
  }

  // Contested Territory
  static BoxDecoration contestedBorder() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: GameColors.powerAccent, width: 3),
      boxShadow: [
        BoxShadow(
          color: GameColors.powerAccent.withOpacity(0.4),
          blurRadius: 16,
          spreadRadius: 2,
        ),
      ],
    );
  }
}

class GameTypography {
  // Use Google Fonts in pubspec.yaml:
  // google_fonts: ^6.1.0
  // Then import: Poppins, Inter, or Montserrat

  static const String fontFamily = 'Poppins'; // Add to pubspec

  // Headers
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: GameColors.textPrimary,
    letterSpacing: -0.5,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: GameColors.textPrimary,
    letterSpacing: -0.3,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: GameColors.textPrimary,
  );

  // Body
  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: GameColors.textPrimary,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: GameColors.textSecondary,
  );

  // Stats
  static const TextStyle statValue = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: GameColors.primaryEnergy,
    letterSpacing: -0.5,
  );

  static const TextStyle statLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: GameColors.textSecondary,
    letterSpacing: 0.5,
  );

  // Button
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.5,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: GameColors.textSecondary,
  );

  // XP & Energy
  static const TextStyle xp = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: GameColors.primaryEnergy,
  );

  // Level Badge
  static const TextStyle level = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

class GameAnimations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);

  static const Curve smooth = Curves.easeInOutCubic;
  static const Curve bounce = Curves.elasticOut;
  static const Curve spring = Curves.easeOutBack;
}

class GameSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

class GameBorderRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double full = 9999;
}
