import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/game_theme.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  // Demo friends data
  final List<Map<String, dynamic>> _friends = [
    {
      'name': 'Rajesh Kumar',
      'avatar': '👨',
      'distance': 12.5,
      'points': 1580,
      'territories': 5,
      'lastActive': '2 mins ago',
      'status': 'walking',
      'color': Colors.blue,
    },
    {
      'name': 'Priya Patel',
      'avatar': '👩',
      'distance': 8.3,
      'points': 1120,
      'territories': 3,
      'lastActive': '15 mins ago',
      'status': 'idle',
      'color': Colors.purple,
    },
    {
      'name': 'Amit Shah',
      'avatar': '👨',
      'distance': 15.7,
      'points': 2040,
      'territories': 7,
      'lastActive': 'Active now',
      'status': 'walking',
      'color': Colors.green,
    },
    {
      'name': 'Neha Desai',
      'avatar': '👩',
      'distance': 6.2,
      'points': 890,
      'territories': 2,
      'lastActive': '1 hour ago',
      'status': 'idle',
      'color': Colors.orange,
    },
    {
      'name': 'Karan Mehta',
      'avatar': '👨',
      'distance': 9.8,
      'points': 1350,
      'territories': 4,
      'lastActive': '3 hours ago',
      'status': 'offline',
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              _showAddFriendDialog();
            },
            tooltip: 'Add Friend',
          ),
          IconButton(
            icon: const Icon(Icons.leaderboard),
            onPressed: () {
              _showLeaderboard();
            },
            tooltip: 'Leaderboard',
          ),
        ],
      ),
      body: Column(
        children: [
          // Stats Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade600, Colors.blue.shade800],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('Friends', '${_friends.length}', Icons.people),
                Container(width: 1, height: 40, color: Colors.white30),
                _buildStatItem(
                  'Active',
                  '${_friends.where((f) => f['status'] == 'walking').length}',
                  Icons.directions_walk,
                ),
                Container(width: 1, height: 40, color: Colors.white30),
                _buildStatItem('Rank', '#2', Icons.emoji_events),
              ],
            ),
          ),

          // Friends List
          Expanded(
            child: ListView.builder(
              itemCount: _friends.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final friend = _friends[index];
                return _buildFriendCard(friend);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildFriendCard(Map<String, dynamic> friend) {
    final isActive = friend['status'] == 'walking';
    final statusColor = isActive ? Colors.green : Colors.grey;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showFriendDetails(friend),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  // Avatar with status indicator
                  Stack(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: friend['color'].withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            friend['avatar'],
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),

                  // Name and status
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          friend['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              isActive ? Icons.directions_walk : Icons.schedule,
                              size: 14,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              friend['lastActive'],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Action button
                  IconButton(
                    icon: const Icon(Icons.location_on),
                    color: friend['color'],
                    onPressed: () => _viewFriendOnMap(friend),
                    tooltip: 'View on Map',
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 12),

              // Stats Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSmallStat(
                    '${friend['distance']} km',
                    'Distance',
                    Icons.route,
                    friend['color'],
                  ),
                  _buildSmallStat(
                    '${friend['points']}',
                    'Points',
                    Icons.stars,
                    friend['color'],
                  ),
                  _buildSmallStat(
                    '${friend['territories']}',
                    'Territories',
                    Icons.flag,
                    friend['color'],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallStat(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
      ],
    );
  }

  void _showFriendDetails(Map<String, dynamic> friend) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(friend['avatar'], style: const TextStyle(fontSize: 64)),
            const SizedBox(height: 16),
            Text(
              friend['name'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              friend['lastActive'],
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _viewFriendOnMap(friend);
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('View on Map'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: friend['color'],
                    foregroundColor: Colors.white,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _challengeFriend(friend);
                  },
                  icon: const Icon(Icons.sports_martial_arts),
                  label: const Text('Challenge'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _viewFriendOnMap(Map<String, dynamic> friend) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing ${friend['name']} on map...'),
        action: SnackBarAction(
          label: 'Go to Map',
          onPressed: () {
            // Navigate to map tab - will be handled by MainScreen
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _challengeFriend(Map<String, dynamic> friend) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Challenge Friend'),
        content: Text('Challenge ${friend['name']} to capture more territory?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Challenge sent to ${friend['name']}! 🎯'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Send Challenge'),
          ),
        ],
      ),
    );
  }

  void _showAddFriendDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Friend'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Friend Code',
                hintText: 'Enter friend code',
                prefixIcon: Icon(Icons.qr_code),
              ),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan QR Code'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showLeaderboard() {
    // Sort friends by points
    final sortedFriends = List<Map<String, dynamic>>.from(_friends)
      ..sort((a, b) => (b['points'] as int).compareTo(a['points'] as int));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: const BoxDecoration(
          color: GameColors.background,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(GameBorderRadius.xxl),
          ),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.symmetric(vertical: GameSpacing.md),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: GameColors.borderMedium,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Container(
              margin: const EdgeInsets.symmetric(horizontal: GameSpacing.lg),
              padding: const EdgeInsets.all(GameSpacing.md),
              decoration: GameStyles.premiumCard(
                gradient: GameColors.heroGradient,
                glowColor: GameColors.primaryEnergy,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emoji_events, color: Colors.white, size: 28),
                  const SizedBox(width: GameSpacing.sm),
                  Text(
                    'LEADERBOARD',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: GameSpacing.lg),

            // Podium - Top 3
            if (sortedFriends.length >= 3)
              Container(
                height: 200,
                margin: const EdgeInsets.symmetric(horizontal: GameSpacing.lg),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // 2nd Place
                    Expanded(
                      child: _buildPodiumCard(
                        sortedFriends[1],
                        2,
                        160,
                        GameColors.borderMedium,
                        const LinearGradient(
                          colors: [Color(0xFFC0C0C0), Color(0xFFE8E8E8)],
                        ),
                      ),
                    ),
                    const SizedBox(width: GameSpacing.sm),
                    // 1st Place - Tallest
                    Expanded(
                      child: _buildPodiumCard(
                        sortedFriends[0],
                        1,
                        200,
                        GameColors.warning,
                        const LinearGradient(
                          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                        ),
                      ),
                    ),
                    const SizedBox(width: GameSpacing.sm),
                    // 3rd Place
                    Expanded(
                      child: _buildPodiumCard(
                        sortedFriends[2],
                        3,
                        140,
                        const Color(0xFFCD7F32),
                        const LinearGradient(
                          colors: [Color(0xFFCD7F32), Color(0xFFB87333)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: GameSpacing.lg),

            // Rest of the list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: GameSpacing.lg),
                itemCount:
                    sortedFriends.length - (sortedFriends.length >= 3 ? 3 : 0),
                itemBuilder: (context, index) {
                  final actualIndex =
                      index + (sortedFriends.length >= 3 ? 3 : 0);
                  final friend = sortedFriends[actualIndex];
                  final rank = actualIndex + 1;

                  return Container(
                    margin: const EdgeInsets.only(bottom: GameSpacing.sm),
                    decoration: GameStyles.glassCard(),
                    child: Padding(
                      padding: const EdgeInsets.all(GameSpacing.md),
                      child: Row(
                        children: [
                          // Rank
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: GameColors.primaryGradient,
                              borderRadius: BorderRadius.circular(
                                GameBorderRadius.md,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '#$rank',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: GameSpacing.md),
                          // Avatar
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: (friend['color'] as Color).withOpacity(
                                0.2,
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: friend['color'],
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              friend['avatar'],
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                          const SizedBox(width: GameSpacing.md),
                          // Name & Stats
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  friend['name'],
                                  style: GameTypography.body.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${friend['territories']} territories • ${friend['distance']} km',
                                  style: GameTypography.caption,
                                ),
                              ],
                            ),
                          ),
                          // Points
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.stars,
                                    color: GameColors.warning,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${friend['points']}',
                                    style: GameTypography.statValue.copyWith(
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              Text('XP', style: GameTypography.caption),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodiumCard(
    Map<String, dynamic> friend,
    int rank,
    double height,
    Color borderColor,
    Gradient gradient,
  ) {
    final medal = rank == 1
        ? '🥇'
        : rank == 2
        ? '🥈'
        : '🥉';

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Avatar with Crown for #1
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: gradient,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: borderColor.withOpacity(0.4),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                friend['avatar'],
                style: const TextStyle(fontSize: 28),
              ),
            ),
            if (rank == 1)
              Positioned(
                top: -10,
                left: 0,
                right: 0,
                child: Center(
                  child: Text('👑', style: const TextStyle(fontSize: 24)),
                ),
              ),
          ],
        ),
        const SizedBox(height: GameSpacing.xs),
        // Name
        Text(
          friend['name'].toString().split(' ')[0],
          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: GameSpacing.xs),
        // Podium Base
        Container(
          height: height,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(GameBorderRadius.md),
            ),
            border: Border.all(color: borderColor, width: 2),
            boxShadow: [
              BoxShadow(
                color: borderColor.withOpacity(0.3),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(medal, style: const TextStyle(fontSize: 32)),
              const SizedBox(height: GameSpacing.xs),
              Text(
                '#$rank',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: GameSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: GameSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${friend['points']}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'XP',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
