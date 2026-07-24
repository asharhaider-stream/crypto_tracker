import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/coin_model.dart';

class MiniCoinRow extends StatelessWidget {
  final Coins coin;

  const MiniCoinRow({
    super.key,
    required this.coin,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = (coin.priceChangePercentage24h ?? 0) >= 0;
    final changeColor = isPositive
        ? const Color(0xFF0ECB81)
        : const Color(0xFFF6465D);

    
    final priceFormatter = NumberFormat.currency(
      symbol: '\$',
      decimalDigits: coin.currentPrice < 1 ? 2 : 2,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 9,
            backgroundColor: Colors.transparent,
            backgroundImage: NetworkImage(coin.image),
          ),
          const SizedBox(width: 6),
          Text(
            coin.symbol.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          
          const Spacer(),

          Text(
            priceFormatter.format(coin.currentPrice),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${isPositive ? '+' : ''}${(coin.priceChangePercentage24h ?? 0).toStringAsFixed(1)}%',
            style: TextStyle(
              color: changeColor,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}