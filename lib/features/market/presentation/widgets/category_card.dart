import 'package:flutter/material.dart';
import '../../data/models/coin_model.dart';
import 'mini_coin_row.dart'; // Import your new MiniCoinRow!

class CategoryCard extends StatelessWidget {
  final String title;
  final List<Coins> coins;

  const CategoryCard({
    super.key,
    required this.title,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2329), // Binance Dark Card Color
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2B313A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row: Title & Arrow
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 8),

          // List of Mini Coin Rows
          ...coins.map((coin) => MiniCoinRow(coin: coin)),
        ],
      ),
    );
  }
}