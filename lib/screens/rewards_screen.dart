import 'package:flutter/material.dart';
import '../models/product_model.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  // Demo products - Fitness themed
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Premium Water Bottle',
      description: 'Insulated stainless steel bottle',
      pointsCost: 300,
      imageUrl: '',
      category: 'equipment',
    ),
    Product(
      id: '2',
      name: 'Fitness Tracker Band',
      description: 'Track your daily activities',
      pointsCost: 500,
      imageUrl: '',
      category: 'wearable',
    ),
    Product(
      id: '3',
      name: 'Smart Watch',
      description: 'Advanced fitness monitoring',
      pointsCost: 1200,
      imageUrl: '',
      category: 'tech',
    ),
    Product(
      id: '4',
      name: 'Yoga Mat Set',
      description: 'Premium non-slip mat with bag',
      pointsCost: 400,
      imageUrl: '',
      category: 'equipment',
    ),
    Product(
      id: '5',
      name: 'Running Shoes',
      description: 'Professional grade athletic shoes',
      pointsCost: 900,
      imageUrl: '',
      category: 'apparel',
    ),
    Product(
      id: '6',
      name: 'Resistance Bands Pack',
      description: 'Set of 5 different resistance levels',
      pointsCost: 250,
      imageUrl: '',
      category: 'equipment',
    ),
  ];

  void _purchaseProduct(Product product, int currentPoints) {
    if (currentPoints >= product.pointsCost) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Confirm Purchase'),
          content: Text(
            'Purchase ${product.name} for ${product.pointsCost} points?',
          ),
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
                    content: Text('${product.name} claimed successfully! 🎉'),
                    backgroundColor: const Color(0xFF10B981),
                  ),
                );
              },
              child: const Text('Purchase'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not enough points! Keep walking to earn more.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const int currentPoints = 500; // Hardcoded points value

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(title: const Text('FITNESS REWARDS'), elevation: 0),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFE74C3C),
                  Color(0xFFFF6B6B),
                ], // Laser red gradient
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.emoji_events,
                  size: 48,
                  color: Color(0xFFFFE66D),
                ),
                const SizedBox(height: 8),
                const Text(
                  'FITNESS POINTS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  '$currentPoints',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                final canAfford = currentPoints >= product.pointsCost;

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: _getCategoryColor(product.category),
                      child: Icon(
                        _getCategoryIcon(product.category),
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(product.description),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.stars,
                              size: 16,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${product.pointsCost} points',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: canAfford ? Colors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: ElevatedButton(
                      onPressed: canAfford
                          ? () => _purchaseProduct(product, currentPoints)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: canAfford ? Colors.blue : Colors.grey,
                      ),
                      child: const Text('Buy'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'fitness_gear':
        return Colors.orange;
      case 'nutrition':
        return Colors.green;
      case 'accessories':
        return Colors.purple;
      default:
        return Colors.blue;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'fitness_gear':
        return Icons.fitness_center;
      case 'nutrition':
        return Icons.restaurant;
      case 'accessories':
        return Icons.watch;
      default:
        return Icons.shopping_bag;
    }
  }
}
