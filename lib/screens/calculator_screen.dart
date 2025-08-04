import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _buyPriceController = TextEditingController();
  final _sellPriceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _commissionsController = TextEditingController(text: '0');

  double _profit = 0;
  double _profitPercentage = 0;
  bool _isCalculated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Calcolatore Profitti & Perdite',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Calcola i tuoi guadagni o perdite su un investimento',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            ),
            SizedBox(height: 32),

            // Prezzo di acquisto
            _buildInputField(
              controller: _buyPriceController,
              label: 'Prezzo di Acquisto (€)',
              icon: Icons.arrow_downward,
              color: Colors.green,
            ),
            SizedBox(height: 16),

            // Prezzo di vendita
            _buildInputField(
              controller: _sellPriceController,
              label: 'Prezzo di Vendita (€)',
              icon: Icons.arrow_upward,
              color: Colors.red,
            ),
            SizedBox(height: 16),

            // Quantità
            _buildInputField(
              controller: _quantityController,
              label: 'Quantità',
              icon: Icons.layers,
              color: Colors.blue,
            ),
            SizedBox(height: 16),

            // Commissioni
            _buildInputField(
              controller: _commissionsController,
              label: 'Commissioni Totali (€)',
              icon: Icons.receipt,
              color: Colors.orange,
            ),
            SizedBox(height: 32),

            // Pulsante calcola
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _calculateProfit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Calcola',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            if (_isCalculated) ...[
              SizedBox(height: 32),
              _buildResultCard(),
              SizedBox(height: 20),
              _buildDetailedBreakdown(),
            ],

            SizedBox(height: 32),
            _buildTipsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: color),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: color, width: 2),
        ),
      ),
      onChanged: (value) {
        if (_isCalculated) {
          setState(() {
            _isCalculated = false;
          });
        }
      },
    );
  }

  Widget _buildResultCard() {
    final isProfit = _profit >= 0;

    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isProfit
                ? [Colors.green[400]!, Colors.green[600]!]
                : [Colors.red[400]!, Colors.red[600]!],
          ),
        ),
        child: Column(
          children: [
            Icon(
              isProfit ? Icons.trending_up : Icons.trending_down,
              size: 48,
              color: Colors.white,
            ),
            SizedBox(height: 12),
            Text(
              isProfit ? 'PROFITTO' : 'PERDITA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '€${_profit.abs().toStringAsFixed(2)}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${_profitPercentage >= 0 ? '+' : ''}${_profitPercentage.toStringAsFixed(2)}%',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedBreakdown() {
    final buyPrice = double.tryParse(_buyPriceController.text) ?? 0;
    final sellPrice = double.tryParse(_sellPriceController.text) ?? 0;
    final quantity = double.tryParse(_quantityController.text) ?? 0;
    final commissions = double.tryParse(_commissionsController.text) ?? 0;

    final totalBuy = buyPrice * quantity;
    final totalSell = sellPrice * quantity;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dettaglio Calcolo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            _buildBreakdownItem('Investimento iniziale:', '€${totalBuy.toStringAsFixed(2)}'),
            _buildBreakdownItem('Valore di vendita:', '€${totalSell.toStringAsFixed(2)}'),
            _buildBreakdownItem('Commissioni:', '€${commissions.toStringAsFixed(2)}'),
            Divider(),
            _buildBreakdownItem(
              'Risultato netto:',
              '€${_profit.toStringAsFixed(2)}',
              isTotal: true,
              isProfit: _profit >= 0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownItem(String label, String value, {bool isTotal = false, bool isProfit = true}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal
                  ? (isProfit ? Colors.green : Colors.red)
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Consigli per il Trading',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            _buildTip('💡', 'Considera sempre le commissioni nel calcolo dei profitti'),
            _buildTip('📊', 'Diversifica il tuo portafoglio per ridurre i rischi'),
            _buildTip('⏰', 'Non investire mai denaro che non puoi permetterti di perdere'),
            _buildTip('📈', 'Studia sempre prima di investire in un titolo'),
            _buildTip('🎯', 'Imposta sempre stop-loss e take-profit'),
            _buildTip('📰', 'Tieni conto delle notizie e degli eventi di mercato'),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String emoji, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: TextStyle(fontSize: 16)),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }

  void _calculateProfit() {
    final buyPrice = double.tryParse(_buyPriceController.text) ?? 0;
    final sellPrice = double.tryParse(_sellPriceController.text) ?? 0;
    final quantity = double.tryParse(_quantityController.text) ?? 0;
    final commissions = double.tryParse(_commissionsController.text) ?? 0;

    if (buyPrice <= 0 || sellPrice <= 0 || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Inserisci valori validi per tutti i campi obbligatori'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final totalBuy = buyPrice * quantity;
    final totalSell = sellPrice * quantity;

    setState(() {
      _profit = totalSell - totalBuy - commissions;
      _profitPercentage = (_profit / totalBuy) * 100;
      _isCalculated = true;
    });

    // Mostra feedback visivo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_profit >= 0 ? 'Calcolo completato: Profitto!' : 'Calcolo completato: Perdita'),
        backgroundColor: _profit >= 0 ? Colors.green : Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _clearAll() {
    setState(() {
      _buyPriceController.clear();
      _sellPriceController.clear();
      _quantityController.clear();
      _commissionsController.text = '0';
      _profit = 0;
      _profitPercentage = 0;
      _isCalculated = false;
    });
  }

  @override
  void dispose() {
    _buyPriceController.dispose();
    _sellPriceController.dispose();
    _quantityController.dispose();
    _commissionsController.dispose();
    super.dispose();
  }
}