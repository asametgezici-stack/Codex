import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class CurrencyService {
  static double _cachedRate = 34.50; // Varsayılan/Yedek kur
  static DateTime? _lastUpdate;

  static Future<double> getUsdRate() async {
    // Günde sadece bir kez veya uygulama açılışında çekmek yeterlidir
    if (_lastUpdate != null &&
        DateTime.now().difference(_lastUpdate!).inHours < 12) {
      return _cachedRate;
    }

    try {
      final response = await http
          .get(Uri.parse('https://api.exchangerate-api.com/v4/latest/USD'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _cachedRate = (data['rates']['TRY'] as num).toDouble();
        _lastUpdate = DateTime.now();
      }
    } catch (e) {
      debugPrint("Kur çekme hatası: $e");
    }
    return _cachedRate;
  }
}
