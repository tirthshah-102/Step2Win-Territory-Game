import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/game_theme.dart';
import 'main_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final levelProgress = (500 % 1000) / 1000;

    return Scaffold(
      backgroundColor: GameColors.background,
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content
            CustomScrollView(
              slivers: [
                // Glass HUD Top Panel
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.all(GameSpacing.md),
                    decoration: GameStyles.glassCard(
                      borderColor: GameColors.primaryEnergy.withOpacity(0.3),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(GameBorderRadius.xl),
                      child: Container(
                        padding: const EdgeInsets.all(GameSpacing.lg),
                        child: Column(
                          children: [
                            // Player Info Row
                            Row(
                              children: [
                                // Avatar with Level Ring
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Animated Ring
                                    ScaleTransition(
                                      scale: _pulseAnimation,
                                      child: Container(
                                        width: 70,
                                        height: 70,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: GameColors.primaryGradient,
                                          boxShadow: [
                                            BoxShadow(
                                              color: GameColors.primaryEnergy
                                                  .withOpacity(0.4),
                                              blurRadius: 16,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Avatar
                                    Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 3,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        size: 32,
                                        color: GameColors.primaryEnergy,
                                      ),
                                    ),
                                    // Level Badge
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          gradient: GameColors.powerGradient,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2,
                                          ),
                                        ),
                                        child: Text(
                                          '5',
                                          style: GameTypography.level,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: GameSpacing.md),
                                // Name & Stats
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.stars,
                                            size: 16,
                                            color: GameColors.warning,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Player',
                                            style: GameTypography.h3,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            '⚡ 500 XP',
                                            style: GameTypography.xp.copyWith(
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(width: GameSpacing.md),
                                          Text(
                                            '🏆 Rank #50',
                                            style: GameTypography.caption
                                                .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: GameColors.textPrimary,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Shield Status removed
                              ],
                            ),
                            const SizedBox(height: GameSpacing.md),
                            // XP Progress Bar
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Level 5',
                                      style: GameTypography.caption,
                                    ),
                                    Text(
                                      '${(500 % 1000)} / 1000 XP',
                                      style: GameTypography.caption.copyWith(
                                        color: GameColors.primaryEnergy,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: GameColors.borderLight,
                                    borderRadius: BorderRadius.circular(
                                      GameBorderRadius.full,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      FractionallySizedBox(
                                        widthFactor: levelProgress,
                                        child: Container(
                                          decoration: GameStyles.xpBar(),
                                        ),
                                      ),
                                      // Glow at end
                                      if (levelProgress > 0.1)
                                        Positioned(
                                          left:
                                              MediaQuery.of(
                                                    context,
                                                  ).size.width *
                                                  0.85 *
                                                  levelProgress -
                                              20,
                                          child: Container(
                                            width: 24,
                                            height: 12,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.transparent,
                                                  GameColors.primaryEnergy
                                                      .withOpacity(0.8),
                                                  Colors.transparent,
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: GameSpacing.sm),
                ),

                // Daily Missions Panel
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: GameSpacing.md,
                    ),
                    decoration: GameStyles.glassCard(
                      borderColor: GameColors.powerAccent.withOpacity(0.3),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(GameSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: GameColors.powerGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.flag,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: GameSpacing.sm),
                              Text(
                                'DAILY MISSIONS',
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: GameColors.powerAccent,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: GameSpacing.md),
                          _buildMissionItem(
                            '🏃 Walk 3 KM Today',
                            10.0 % 3,
                            3.0,
                            '+100 XP',
                          ),
                          const SizedBox(height: GameSpacing.sm),
                          _buildMissionItem(
                            '⚔️ Capture 2 New Zones',
                            (5 % 2).toDouble(),
                            2.0,
                            '+150 XP',
                          ),
                          const SizedBox(height: GameSpacing.sm),
                          _buildMissionItem(
                            '🔥 Maintain 3 Day Streak',
                            3.0,
                            4.0,
                            '+200 XP',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: GameSpacing.sm),
                ),

                // Battle Stats Grid
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: GameSpacing.md,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            Icons.terrain,
                            '5',
                            'Territories',
                            GameColors.victory,
                            GameColors.victoryGradient,
                          ),
                        ),
                        const SizedBox(width: GameSpacing.sm),
                        Expanded(
                          child: _buildStatCard(
                            Icons.local_fire_department,
                            '3',
                            'Day Streak',
                            GameColors.warning,
                            const LinearGradient(
                              colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: GameSpacing.sm),
                ),

                // Territory Control Card
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: GameSpacing.md,
                    ),
                    decoration: GameStyles.premiumCard(
                      gradient: GameColors.primaryGradient,
                      glowColor: GameColors.primaryEnergy,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(GameSpacing.lg),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildTerritoryInfo(
                                Icons.public,
                                'Distance',
                                '10.0 km',
                              ),
                              Container(
                                width: 1.5,
                                height: 40,
                                color: Colors.white.withOpacity(0.3),
                              ),
                              _buildTerritoryInfo(
                                Icons.military_tech,
                                'Battles',
                                '5',
                              ),
                              Container(
                                width: 1.5,
                                height: 40,
                                color: Colors.white.withOpacity(0.3),
                              ),
                              _buildTerritoryInfo(
                                Icons.bolt,
                                'Power',
                                (500 / 10).toStringAsFixed(0),
                              ),
                            ],
                          ),
                          const SizedBox(height: GameSpacing.md),
                          Container(
                            width: double.infinity,
                            decoration: GameStyles.actionButton(
                              gradient: GameColors.powerGradient,
                              glowColor: GameColors.powerAccent,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  final mainScreenState = context
                                      .findAncestorStateOfType<
                                        MainScreenState
                                      >();
                                  if (mainScreenState != null) {
                                    mainScreenState.navigateToTab(1);
                                  }
                                },
                                borderRadius: BorderRadius.circular(
                                  GameBorderRadius.md,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: GameSpacing.md,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.rocket_launch,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: GameSpacing.sm),
                                      Text(
                                        'START WALK',
                                        style: GameTypography.button.copyWith(
                                          letterSpacing: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: GameSpacing.sm),
                ),

                // Quick Actions
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: GameSpacing.md,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildActionCard(
                            context,
                            Icons.shopping_bag,
                            'Reward\nArmory',
                            GameColors.shield,
                            GameColors.shieldGradient,
                            () {
                              final mainScreenState = context
                                  .findAncestorStateOfType<MainScreenState>();
                              if (mainScreenState != null) {
                                mainScreenState.navigateToTab(2);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: GameSpacing.sm),
                        Expanded(
                          child: _buildActionCard(
                            context,
                            Icons.emoji_events,
                            'Leader\nboard',
                            GameColors.warning,
                            const LinearGradient(
                              colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                            ),
                            () {
                              final mainScreenState = context
                                  .findAncestorStateOfType<MainScreenState>();
                              if (mainScreenState != null) {
                                mainScreenState.navigateToTab(3);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMissionItem(
    String title,
    double current,
    double target,
    String reward,
  ) {
    final progress = (current / target).clamp(0.0, 1.0);
    final isComplete = progress >= 1.0;

    return Container(
      padding: const EdgeInsets.all(GameSpacing.md),
      decoration: BoxDecoration(
        color: isComplete
            ? GameColors.victory.withOpacity(0.1)
            : Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(GameBorderRadius.md),
        border: Border.all(
          color: isComplete ? GameColors.victory : GameColors.borderLight,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isComplete
                        ? GameColors.victory
                        : GameColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  gradient: isComplete
                      ? GameColors.victoryGradient
                      : GameColors.primaryGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isComplete ? '✓ Done' : reward,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(GameBorderRadius.full),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: GameColors.borderLight,
              valueColor: AlwaysStoppedAnimation<Color>(
                isComplete ? GameColors.victory : GameColors.primaryEnergy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    IconData icon,
    String value,
    String label,
    Color color,
    Gradient gradient,
  ) {
    return Container(
      decoration: GameStyles.glassCard(borderColor: color.withOpacity(0.3)),
      child: Padding(
        padding: const EdgeInsets.all(GameSpacing.md),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(GameBorderRadius.md),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: GameSpacing.sm),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(label, style: GameTypography.caption),
          ],
        ),
      ),
    );
  }

  Widget _buildTerritoryInfo(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Gradient gradient,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: GameStyles.premiumCard(
          gradient: gradient,
          glowColor: color,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: GameSpacing.lg),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 32),
              const SizedBox(height: GameSpacing.sm),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
