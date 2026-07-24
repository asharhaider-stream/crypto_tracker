import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coin_model.dart';

class MarketService {
  static const String _baseUrl = 'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd';

  Future<List<Coins>> fetchCoins() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if(response.statusCode == 200){
      final List<dynamic> data = jsonDecode(response.body);

      return data.map((json) => Coins.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load crypto market data');
    }
  }
}