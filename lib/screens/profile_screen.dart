import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/game_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _levelRingController;

  @override
  void initState() {
    super.initState();
    _levelRingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _levelRingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Hardcoded user values
    const username = 'Player';
    const email = 'player@step2win.com';
    const points = 500;
    const level = 5;
    const totalDistance = 10.0;
    const currentStreak = 3;
    const totalWalkingSessions = 15;

    final levelProgress = (points % 1000) / 1000;

    return Scaffold(
      backgroundColor: GameColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Hero Profile Header
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(GameSpacing.md),
                decoration: GameStyles.premiumCard(
                  gradient: GameColors.heroGradient,
                  glowColor: GameColors.primaryEnergy,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(GameSpacing.xl),
                  child: Column(
                    children: [
                      // Avatar with Animated Level Ring
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Rotating animation
                          RotationTransition(
                            turns: _levelRingController,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: SweepGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.1),
                                    Colors.white,
                                    Colors.white.withOpacity(0.1),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Avatar
                          Container(
                            width: 100,
                            height: 100,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              username[0].toUpperCase(),
                              style: GoogleFonts.poppins(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: GameColors.primaryEnergy,
                              ),
                            ),
                          ),
                          // Level Badge
                          Positioned(
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: GameColors.powerGradient,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: GameColors.powerAccent.withOpacity(
                                      0.5,
                                    ),
                                    blurRadius: 12,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Text(
                                'LVL $level',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: GameSpacing.md),
                      // Username
                      Text(
                        username,
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: GameSpacing.xs),
                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: GameSpacing.md),
                      // XP Progress
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'XP Progress',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                '${points % 1000} / 1000 XP',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(
                                GameBorderRadius.full,
                              ),
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: levelProgress,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    GameBorderRadius.full,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.5),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Battle Stats
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: GameSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BATTLE STATS',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: GameColors.textPrimary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: GameSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.stars,
                            label: 'Total XP',
                            value: '$points',
                            gradient: GameColors.primaryGradient,
                            color: GameColors.primaryEnergy,
                          ),
                        ),
                        const SizedBox(width: GameSpacing.sm),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.terrain,
                            label: 'Distance',
                            value: '${totalDistance.toStringAsFixed(1)} km',
                            gradient: GameColors.victoryGradient,
                            color: GameColors.victory,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: GameSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.local_fire_department,
                            label: 'Streak',
                            value: '$currentStreak days',
                            gradient: GameColors.powerGradient,
                            color: GameColors.powerAccent,
                          ),
                        ),
                        const SizedBox(width: GameSpacing.sm),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.flag,
                            label: 'Sessions',
                            value: '$totalWalkingSessions',
                            gradient: GameColors.shieldGradient,
                            color: GameColors.shield,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Gradient gradient;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: GameStyles.glassCard(borderColor: color.withOpacity(0.3)),
      child: Padding(
        padding: const EdgeInsets.all(GameSpacing.md),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(GameSpacing.sm),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(GameBorderRadius.sm),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: GameSpacing.sm),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: GameSpacing.xs),
            Text(
              label,
              style: GameTypography.caption.copyWith(fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
