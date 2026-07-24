import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/coin_model.dart';
import '../../data/services/market_service.dart';

// 1. The Notifier: Manages state and calls your MarketService
class MarketNotifier extends AsyncNotifier<List<Coins>> {
  final MarketService _service = MarketService();

  @override
  FutureOr<List<Coins>> build() {
    // When the UI first listens, fetch the coins!
    return _service.fetchCoins();
  }

  // Helper to refresh data if user pulls to refresh
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _service.fetchCoins());
  }
}

// 2. The Provider: The global variable the UI listens to
final marketNotifierProvider = AsyncNotifierProvider<MarketNotifier, List<Coins>>(
  MarketNotifier.new,
);