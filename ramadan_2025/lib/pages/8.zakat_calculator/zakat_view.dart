import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ZakatCalculator extends StatefulWidget {
  @override
  _ZakatCalculatorState createState() => _ZakatCalculatorState();
}

class _ZakatCalculatorState extends State<ZakatCalculator> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _goldController = TextEditingController();
  final TextEditingController _silverController = TextEditingController();
  final TextEditingController _cashController = TextEditingController();
  final TextEditingController _businessController = TextEditingController();
  final TextEditingController _loanController = TextEditingController();

  double _goldPrice = 87560; // ১ ভরি স্বর্ণের মূল্য (হালনাগাদ করুন)
  double _silverPrice = 1050; // ১ ভরি রূপার মূল্য (হালনাগাদ করুন)
  double _nisabGold = 7.5; // নিসাব সোনা (ভরি)
  double _nisabSilver = 52.5; // নিসাব রূপা (ভরি)

  void _calculateZakat() {
    if (_formKey.currentState!.validate()) {
      double gold = double.tryParse(_goldController.text) ?? 0;
      double silver = double.tryParse(_silverController.text) ?? 0;
      double cash = double.tryParse(_cashController.text) ?? 0;
      double business = double.tryParse(_businessController.text) ?? 0;
      double loan = double.tryParse(_loanController.text) ?? 0;

      double totalGoldValue = gold * _goldPrice;
      double totalSilverValue = silver * _silverPrice;
      double totalAssets = totalGoldValue + totalSilverValue + cash + business - loan;

      double nisabGoldValue = _nisabGold * _goldPrice;
      double nisabSilverValue = _nisabSilver * _silverPrice;
      double nisab = nisabGoldValue < nisabSilverValue ? nisabGoldValue : nisabSilverValue;

      double zakatAmount = totalAssets >= nisab ? totalAssets * 0.025 : 0;
      _showResultDialog(totalAssets, nisab, zakatAmount);
    }
  }

  void _showResultDialog(double totalAssets, double nisab, double zakatAmount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black87,
        title: Text('জাকাতের ফলাফল', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('মোট সম্পদ: ${totalAssets.toStringAsFixed(2)} টাকা',
                style: TextStyle(color: Colors.white)),
            Text('নিসাবের পরিমাণ: ${nisab.toStringAsFixed(2)} টাকা',
                style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            zakatAmount > 0
                ? Text('জাকাতের পরিমাণ: ${zakatAmount.toStringAsFixed(2)} টাকা',
                    style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold))
                : Text('জাকাত ফরজ নয়',
                    style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ঠিক আছে', style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('জাকাত ক্যালকুলেটর', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildInputField('সোনার পরিমাণ (ভরি)', _goldController),
                _buildInputField('রূপার পরিমাণ (ভরি)', _silverController),
                _buildInputField('নগদ টাকা/ব্যাংক ব্যালেন্স', _cashController),
                _buildInputField('ব্যবসায়িক পণ্যের মূল্য', _businessController),
                _buildInputField('ঋণ/দেনা (যদি থাকে)', _loanController),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _calculateZakat,
                  child: Text('জাকাত নির্ণয় করুন', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white),
          border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
          suffixText: 'টাকা',
          suffixStyle: TextStyle(color: Colors.white),
        ),
        validator: (value) {
          if (value!.isEmpty) return 'দয়া করে পরিমাণ লিখুন';
          return null;
        },
      ),
    );
  }
}
