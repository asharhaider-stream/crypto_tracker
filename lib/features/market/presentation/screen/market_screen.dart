import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/coin_model.dart';
import '../providers/market_provider.dart';
import '../widgets/category_card.dart';
import '../widgets/market_header.dart';
import '../widgets/market_tile.dart';

class MarketScreen extends ConsumerWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marketState = ref.watch(marketNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121418),
      appBar: AppBar(
        backgroundColor: const Color(0xFF181A20),
        elevation: 0,
        title: const Text(
          'Markets',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.grey),
            onPressed: () {
              ref.read(marketNotifierProvider.notifier).refresh();
            },
          ),
        ],
      ),
      body: marketState.when(
        data: (coins) {
          // 1. Top Gainers
          final topGainers = List<Coins>.from(coins)
            ..sort((a, b) => (b.priceChangePercentage24h ?? 0)
                .compareTo(a.priceChangePercentage24h ?? 0));

          // 2. Top Losers (using verified coin fields instead of missing totalVolume)
          final topLosers = List<Coins>.from(coins)
            ..sort((a, b) => (a.priceChangePercentage24h ?? 0)
                .compareTo(b.priceChangePercentage24h ?? 0));

          final hotCoins = coins.take(3).toList();
          final gainersTop3 = topGainers.take(3).toList();
          final losersTop3 = topLosers.take(3).toList();

          return RefreshIndicator(
            color: const Color(0xFFF0B90B),
            backgroundColor: const Color(0xFF1E2329),
            onRefresh: () async {
              await ref.read(marketNotifierProvider.notifier).refresh();
            },
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: CustomScrollView(
                  slivers: [
                    // Carousel Section
                    
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Card 1: Snaps to the Left
                    Expanded(
                      child: CategoryCard(title: 'Hot', coins: hotCoins),
                    ),
                    const SizedBox(width: 16),
                    
                    // Card 2: Snaps to the Center
                    Expanded(
                      child: CategoryCard(title: 'Top Gainers', coins: gainersTop3),
                    ),
                    const SizedBox(width: 16), 
                    
                    // Card 3: Snaps to the Right
                    Expanded(
                      child: CategoryCard(title: 'Top Losers', coins: losersTop3),
                    ),
                  ],
                ),
              ),
            ),

                    // Column Headers
                    const SliverToBoxAdapter(
                      child: MarketHeader(),
                    ),

                    // Coin List
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return Column(
                            children: [
                              MarketTile(coin: coins[index]),
                              const Divider(
                                color: Color(0xFF2B313A),
                                height: 1,
                              ),
                            ],
                          );
                        },
                        childCount: coins.length,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: Color(0xFFF0B90B)),
        ),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Color(0xFFF6465D),
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  'Error loading market data:\n$error',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E2329),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ref.read(marketNotifierProvider.notifier).refresh();
                  },
                  child: const Text('Try Again'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}