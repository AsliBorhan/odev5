import 'package:flutter/material.dart';

class HesapMakinesi extends StatefulWidget {
  const HesapMakinesi({super.key});

  @override
  State<HesapMakinesi> createState() => _HesapMakinesiState();
}

class _HesapMakinesiState extends State<HesapMakinesi> {

  String _input = "";
  double _total = 0;
  bool _showTotal = false;

  List<double> _history = [];

  void _onDigitPress(String digit) {
    setState(() {
      _input += digit;
      _showTotal = false;
    });
  }

  void _onClear() {
    setState(() {
      _input = "";
      _total = 0;
      _history.clear();
      _showTotal = false;
    });
  }

  void _onAdd() {
    if (_input.isNotEmpty) {
      double value = double.parse(_input);
      setState(() {
        _total += value;
        _history.add(value);

  // Burada input sıfırlanıyor ama ekranda gösterilen sadece input olacak
        _input = "";
        _showTotal = false;
      });
    }
  }

  void _onEqual() {
    if (_input.isNotEmpty) {
      double value = double.parse(_input);
      setState(() {
        _total += value;
        _history.add(value);
        _input = "";
      });
    }

    setState(() {
      _showTotal = true;
    });
  }

  Widget _buildButton(String label, {
    Color bgColor = const Color(0xFF333333),
    Color textColor = Colors.white,
    VoidCallback? onPressed
  })
  {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: SizedBox(
        width: label == "0" ? 160 : 70,
        height: 70,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35),
            ),
          ),

          child: Text(
            label,
            style: TextStyle(fontSize: 28, color: textColor),
          ),
        ),
      ),
    );
  }

  String get _historyString {
    if (_history.isEmpty) return "-";
    return _history.join(" + ");
  }

  @override
  Widget build(BuildContext context) {
    String displayText;

    if (_showTotal) {
      displayText = _total.toStringAsFixed(0);
    } else {
      // Sadece son girilen input gösteriliyor, yoksa 0
      displayText = _input.isNotEmpty ? _input : "0";
    }

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: SafeArea(
        child: Column(
          children: [
            // Üst ekran (son girilen sayı veya toplam)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              child: Text(
                displayText,
                style: const TextStyle(
                  fontSize: 48,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.right,
              ),
            ),

            const Divider(color: Colors.white30),
            // Altta geçmiş gösterimi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "$_historyString",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.right,
              ),
            ),

            const Divider(color: Colors.white30),
            // Tuş takımı
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("C", bgColor: Colors.grey, onPressed: _onClear),
                      _buildButton("+", bgColor: Colors.orange, onPressed: _onAdd),
                      _buildButton("=", bgColor: Colors.orange, onPressed: _onEqual),
                    ],
                  ),
                  for (var row in [
                    ["7", "8", "9"],
                    ["4", "5", "6"],
                    ["1", "2", "3"],
                  ])
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: row
                          .map((num) =>
                          _buildButton(num, onPressed: () => _onDigitPress(num)))
                          .toList(),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("0", onPressed: () => _onDigitPress("0")),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
