import 'package:flutter/material.dart';
import '../services/mock_data_service.dart';
import '../widgets/stock_card.dart';
import '../models/stock.dart';

class WatchlistScreen extends StatefulWidget {
  @override
  _WatchlistScreenState createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  List<Stock> _watchlist = [];

  @override
  void initState() {
    super.initState();
    _loadWatchlist();
  }

  void _loadWatchlist() {
    // Simula una watchlist con alcuni titoli
    final allStocks = MockDataService.getStocks();
    _watchlist = allStocks.take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _watchlist.isEmpty ? _buildEmptyState() : _buildWatchlist(),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddStockDialog,
        child: Icon(Icons.add),
        backgroundColor: Colors.blue[800],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          SizedBox(height: 16),
          Text(
            'Nessun titolo nella watchlist',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Aggiungi titoli per monitorarli',
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchlist() {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _watchlist = _watchlist.map((stock) =>
              MockDataService.updateStockPrice(stock)).toList();
        });
      },
      child: ListView.builder(
        padding: EdgeInsets.only(top: 8, bottom: 80),
        itemCount: _watchlist.length,
        itemBuilder: (context, index) {
          final stock = _watchlist[index];
          return Dismissible(
            key: Key(stock.symbol),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              color: Colors.red,
              child: Icon(
                Icons.delete,
                color: Colors.white,
                size: 28,
              ),
            ),
            onDismissed: (direction) {
              setState(() {
                _watchlist.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${stock.symbol} rimosso dalla watchlist'),
                  action: SnackBarAction(
                    label: 'Annulla',
                    onPressed: () {
                      setState(() {
                        _watchlist.insert(index, stock);
                      });
                    },
                  ),
                ),
              );
            },
            child: StockCard(
              stock: stock,
              onTap: () => _showStockDetails(stock),
            ),
          );
        },
      ),
    );
  }

  void _showAddStockDialog() {
    final availableStocks = MockDataService.getStocks()
        .where((stock) => !_watchlist.any((w) => w.symbol == stock.symbol))
        .toList();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Aggiungi alla Watchlist'),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: availableStocks.length,
            itemBuilder: (context, index) {
              final stock = availableStocks[index];
              return ListTile(
                title: Text(stock.symbol),
                subtitle: Text(stock.name),
                trailing: Text(stock.formattedPrice),
                onTap: () {
                  setState(() {
                    _watchlist.add(stock);
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${stock.symbol} aggiunto alla watchlist')),
                  );
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Annulla'),
          ),
        ],
      ),
    );
  }

  void _showStockDetails(Stock stock) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stock.symbol,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              stock.name,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Prezzo attuale:', style: TextStyle(fontSize: 16)),
                Text(stock.formattedPrice, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Variazione:', style: TextStyle(fontSize: 16)),
                Text(
                  '${stock.formattedChange} (${stock.formattedChangePercent})',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: stock.isPositive ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                  foregroundColor: Colors.white,
                ),
                child: Text('Chiudi'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}