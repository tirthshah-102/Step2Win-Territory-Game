import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/game_theme.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> with TickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GameColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Points Balance
            Container(
              margin: const EdgeInsets.all(GameSpacing.md),
              decoration: GameStyles.premiumCard(
                gradient: GameColors.heroGradient,
                glowColor: GameColors.primaryEnergy,
              ),
              child: Padding(
                padding: const EdgeInsets.all(GameSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(
                              GameBorderRadius.md,
                            ),
                          ),
                          child: const Icon(
                            Icons.sports_gymnastics,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: GameSpacing.sm),
                        Text(
                          '🏋️ FITNESS SHOP',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: GameSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(GameSpacing.md),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(
                          GameBorderRadius.md,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.stars,
                            color: Colors.white,
                            size: 28,
                          ),
                          const SizedBox(width: GameSpacing.sm),
                          Text(
                            '500',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: GameSpacing.sm),
                          Text(
                            'XP',
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Shop Items Grid
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: GameSpacing.md),
                crossAxisCount: 2,
                crossAxisSpacing: GameSpacing.sm,
                mainAxisSpacing: GameSpacing.sm,
                childAspectRatio: 0.85,
                children: [
                  _ShopItem(
                    icon: Icons.water_drop,
                    title: '💧 Water Bottle',
                    description: 'Stay hydrated',
                    points: 250,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF06B6D4), Color(0xFF0EA5E9)],
                    ),
                    glowColor: const Color(0xFF06B6D4),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '💧 Premium Water Bottle',
                      250,
                      const Color(0xFF06B6D4),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.watch,
                    title: '⌚ Smart Watch',
                    description: 'Track your fitness',
                    points: 1200,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    glowColor: const Color(0xFF6366F1),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '⌚ Fitness Smart Watch',
                      1200,
                      const Color(0xFF6366F1),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.fitness_center,
                    title: '🏃 Fitness Band',
                    description: 'Track steps better',
                    points: 450,
                    gradient: GameColors.victoryGradient,
                    glowColor: GameColors.victory,
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '🏃 Premium Fitness Band',
                      450,
                      GameColors.victory,
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.self_improvement,
                    title: '🧘 Yoga Mat',
                    description: 'Non-slip surface',
                    points: 350,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF10B981), Color(0xFF059669)],
                    ),
                    glowColor: const Color(0xFF10B981),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '🧘 Premium Yoga Mat',
                      350,
                      const Color(0xFF10B981),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.directions_run,
                    title: '👟 Running Shoes',
                    description: 'Lightweight & comfy',
                    points: 800,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
                    ),
                    glowColor: const Color(0xFFF59E0B),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '👟 Pro Running Shoes',
                      800,
                      const Color(0xFFF59E0B),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.monitor_heart,
                    title: '📊 Fitness Tracker',
                    description: 'Heart rate monitor',
                    points: 650,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEC4899), Color(0xFFF43F5E)],
                    ),
                    glowColor: const Color(0xFFEC4899),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '📊 Advanced Fitness Tracker',
                      650,
                      const Color(0xFFEC4899),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.sports_gymnastics,
                    title: '💪 Resistance Bands',
                    description: 'Strength training',
                    points: 300,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B5CF6), Color(0xFFA78BFA)],
                    ),
                    glowColor: const Color(0xFF8B5CF6),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '💪 Resistance Band Set',
                      300,
                      const Color(0xFF8B5CF6),
                    ),
                  ),
                  _ShopItem(
                    icon: Icons.backpack,
                    title: '🎒 Gym Bag',
                    description: 'Spacious & durable',
                    points: 400,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1F2937), Color(0xFF4B5563)],
                    ),
                    glowColor: const Color(0xFF6B7280),
                    shimmerController: _shimmerController,
                    onPurchase: () => _showPurchaseDialog(
                      context,
                      '🎒 Premium Gym Bag',
                      400,
                      const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPurchaseDialog(
    BuildContext context,
    String itemName,
    int cost,
    Color themeColor,
  ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GameBorderRadius.xl),
        ),
        child: Container(
          decoration: GameStyles.glassCard(
            borderColor: themeColor.withOpacity(0.5),
          ),
          child: Padding(
            padding: const EdgeInsets.all(GameSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(GameSpacing.md),
                  decoration: BoxDecoration(
                    color: themeColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.shopping_cart, color: themeColor, size: 48),
                ),
                const SizedBox(height: GameSpacing.md),
                Text('Unlock Reward', style: GameTypography.h3),
                const SizedBox(height: GameSpacing.sm),
                Text(
                  itemName,
                  style: GameTypography.body.copyWith(
                    fontWeight: FontWeight.bold,
                    color: themeColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: GameSpacing.md),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: GameSpacing.md,
                    vertical: GameSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        themeColor.withOpacity(0.2),
                        themeColor.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(GameBorderRadius.md),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.stars,
                        color: GameColors.warning,
                        size: 20,
                      ),
                      const SizedBox(width: GameSpacing.xs),
                      Text(
                        '$cost XP',
                        style: GameTypography.statValue.copyWith(
                          fontSize: 24,
                          color: themeColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: GameSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: GameSpacing.md,
                          ),
                          side: BorderSide(
                            color: GameColors.borderMedium,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              GameBorderRadius.md,
                            ),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: GameTypography.button.copyWith(
                            color: GameColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: GameSpacing.sm),
                    Expanded(
                      child: Container(
                        decoration: GameStyles.actionButton(
                          gradient: LinearGradient(
                            colors: [themeColor, themeColor.withOpacity(0.8)],
                          ),
                          glowColor: themeColor,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '🎉 $itemName unlocked!',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  backgroundColor: themeColor,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      GameBorderRadius.md,
                                    ),
                                  ),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(
                              GameBorderRadius.md,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: GameSpacing.md,
                              ),
                              child: Center(
                                child: Text(
                                  'Unlock',
                                  style: GameTypography.button,
                                ),
                              ),
                            ),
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
    );
  }
}

class _ShopItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int points;
  final Gradient gradient;
  final Color glowColor;
  final AnimationController shimmerController;
  final VoidCallback onPurchase;

  const _ShopItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.points,
    required this.gradient,
    required this.glowColor,
    required this.shimmerController,
    required this.onPurchase,
  });

  @override
  State<_ShopItem> createState() => _ShopItemState();
}

class _ShopItemState extends State<_ShopItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: (_) => _scaleController.forward(),
        onTapUp: (_) {
          _scaleController.reverse();
          widget.onPurchase();
        },
        onTapCancel: () => _scaleController.reverse(),
        child: Container(
          decoration: GameStyles.glassCard(
            borderColor: widget.glowColor.withOpacity(0.3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(GameBorderRadius.xl),
            child: Stack(
              children: [
                // Gradient background
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.glowColor.withOpacity(0.1),
                          widget.glowColor.withOpacity(0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.all(GameSpacing.md),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon with gradient
                      Container(
                        padding: const EdgeInsets.all(GameSpacing.md),
                        decoration: BoxDecoration(
                          gradient: widget.gradient,
                          borderRadius: BorderRadius.circular(
                            GameBorderRadius.md,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.glowColor.withOpacity(0.4),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(widget.icon, size: 36, color: Colors.white),
                      ),
                      const SizedBox(height: GameSpacing.sm),
                      Text(
                        widget.title,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: GameColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: GameSpacing.xs),
                      Text(
                        widget.description,
                        style: GameTypography.caption.copyWith(fontSize: 11),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      // Price badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: GameSpacing.sm,
                          vertical: GameSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          gradient: widget.gradient,
                          borderRadius: BorderRadius.circular(
                            GameBorderRadius.full,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.stars,
                              color: Colors.white,
                              size: 14,
                            ),
                            const SizedBox(width: GameSpacing.xs),
                            Text(
                              '${widget.points}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
