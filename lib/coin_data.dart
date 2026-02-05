import 'package:http/http.dart' as http;
import 'dart:convert';

const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR'
];

const List<String> cryptoList = [
  'BTC',
  'ETH',
  'LTC',
];

const coinAPIURL = 'https://api.coingecko.com/api/v3/simple/price';

class CoinData {
  /// Fetch price of all cryptos for a given currency
  Future<Map<String, double>> getCoinData(String selectedCurrency) async {
    Map<String, double> cryptoPrices = {};

    for (String crypto in cryptoList) {
      final url =
          '$coinAPIURL?ids=${_convertToCoinGeckoId(crypto)}&vs_currencies=${selectedCurrency.toLowerCase()}';

      try {
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          final decodedData = json.decode(response.body);
          final price =
          decodedData[_convertToCoinGeckoId(crypto)][selectedCurrency.toLowerCase()]?.toDouble();
          cryptoPrices[crypto] = price ?? 0.0;
        } else {
          throw Exception('API Error ${response.statusCode}');
        }
      } catch (e) {
        print('Error fetching $crypto: $e');
        cryptoPrices[crypto] = 0.0;
      }
    }

    return cryptoPrices;
  }

  /// CoinGecko uses full names instead of tickers
  String _convertToCoinGeckoId(String symbol) {
    switch (symbol) {
      case 'BTC':
        return 'bitcoin';
      case 'ETH':
        return 'ethereum';
      case 'LTC':
        return 'litecoin';
      default:
        return symbol.toLowerCase();
    }
  }
}
