import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import '../../data/models/coin_model.dart';

class MarketTile extends StatelessWidget {
  final Coins coin;

  const MarketTile({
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
      decimalDigits: coin.currentPrice < 1 ? 4 : 2,
    );

    return Container(
      color: const Color(0xFF121418),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          
          Expanded(
            flex: 4,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(coin.image),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coin.symbol.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        coin.name,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          
          Expanded(
            flex: 3,
            child: Text(
              priceFormatter.format(coin.currentPrice),
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),

         
          Expanded(
            flex: 3,
            child: Text(
              '${isPositive ? '+' : ''}${(coin.priceChangePercentage24h ?? 0).toStringAsFixed(2)}%',
              textAlign: TextAlign.right,
              style: TextStyle(
                color: changeColor,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}