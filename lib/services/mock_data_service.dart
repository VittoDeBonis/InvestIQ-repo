import 'dart:math';
import '../models/stock.dart';
import '../models/news_item.dart';

class MockDataService {
  static final List<Stock> _stocks = [
    Stock(symbol: 'AAPL', name: 'Apple Inc.', price: 175.50, change: 2.30, changePercent: 1.33),
    Stock(symbol: 'GOOGL', name: 'Alphabet Inc.', price: 2750.20, change: -15.80, changePercent: -0.57),
    Stock(symbol: 'MSFT', name: 'Microsoft Corp.', price: 415.75, change: 8.45, changePercent: 2.08),
    Stock(symbol: 'TSLA', name: 'Tesla Inc.', price: 195.89, change: -3.21, changePercent: -1.61),
    Stock(symbol: 'AMZN', name: 'Amazon.com Inc.', price: 145.67, change: 1.89, changePercent: 1.31),
    Stock(symbol: 'META', name: 'Meta Platforms', price: 485.23, change: 12.45, changePercent: 2.63),
    Stock(symbol: 'NVDA', name: 'NVIDIA Corp.', price: 875.30, change: -8.90, changePercent: -1.01),
  ];

  static final List<NewsItem> _news = [
    NewsItem(
      title: 'Mercati europei in rialzo dopo i dati sulla crescita',
      description: 'I principali indici europei hanno chiuso in territorio positivo dopo la pubblicazione dei dati economici migliori del previsto.',
      publishedAt: DateTime.now().subtract(Duration(hours: 2)),
      source: 'Reuters',
    ),
    NewsItem(
      title: 'Apple presenta nuovi prodotti per il Q4',
      description: 'La casa di Cupertino ha annunciato una serie di novità che potrebbero influenzare positivamente i risultati trimestrali.',
      publishedAt: DateTime.now().subtract(Duration(hours: 5)),
      source: 'TechCrunch',
    ),
    NewsItem(
      title: 'Tesla supera le aspettative di consegna',
      description: 'Il produttore di veicoli elettrici ha comunicato numeri superiori alle previsioni degli analisti per il trimestre.',
      publishedAt: DateTime.now().subtract(Duration(hours: 8)),
      source: 'Bloomberg',
    ),
    NewsItem(
      title: 'Fed mantiene i tassi invariati',
      description: 'La Federal Reserve ha deciso di mantenere i tassi di interesse al livello attuale, come previsto dagli esperti.',
      publishedAt: DateTime.now().subtract(Duration(days: 1)),
      source: 'Financial Times',
    ),
  ];

  static List<Stock> getStocks() {
    return List.from(_stocks);
  }

  static List<NewsItem> getNews() {
    return List.from(_news);
  }

  static Stock updateStockPrice(Stock stock) {
    final random = Random();
    final changePercent = (random.nextDouble() - 0.5) * 4; // -2% to +2%
    final change = stock.price * (changePercent / 100);
    final newPrice = stock.price + change;

    return Stock(
      symbol: stock.symbol,
      name: stock.name,
      price: newPrice,
      change: change,
      changePercent: changePercent,
    );
  }
}