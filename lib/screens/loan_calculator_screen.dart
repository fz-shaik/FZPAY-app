import 'package:flutter/material.dart';
import 'dart:math';

class LoanCalculatorScreen extends StatefulWidget {
  const LoanCalculatorScreen({super.key});

  @override
  State<LoanCalculatorScreen> createState() => _LoanCalculatorScreenState();
}

class _LoanCalculatorScreenState extends State<LoanCalculatorScreen> {
  final TextEditingController _loanAmountController = TextEditingController();
  final TextEditingController _interestRateController = TextEditingController();
  final TextEditingController _loanTenureController = TextEditingController();
  
  double _loanAmount = 100000;
  double _interestRate = 8.5;
  int _loanTenure = 12; // in months
  bool _isYearlyTenure = false;

  @override
  void initState() {
    super.initState();
    _updateControllerValues();
  }

  void _updateControllerValues() {
    _loanAmountController.text = _loanAmount.toInt().toString();
    _interestRateController.text = _interestRate.toStringAsFixed(2);
    _loanTenureController.text = _loanTenure.toString();
  }

  double _calculateEMI() {
    double principal = _loanAmount;
    double rateOfInterest = _interestRate / 12 / 100;
    int tenure = _isYearlyTenure ? _loanTenure * 12 : _loanTenure;
    
    if (rateOfInterest == 0) {
      return principal / tenure;
    }
    
    double emi = (principal * rateOfInterest * pow(1 + rateOfInterest, tenure)) / 
                (pow(1 + rateOfInterest, tenure) - 1);
    return emi;
  }

  double _calculateTotalPayment() {
    return _calculateEMI() * (_isYearlyTenure ? _loanTenure * 12 : _loanTenure);
  }

  double _calculateTotalInterest() {
    return _calculateTotalPayment() - _loanAmount;
  }

  void _updateLoanAmount(double value) {
    setState(() {
      _loanAmount = value;
      _loanAmountController.text = value.toInt().toString();
    });
  }

  void _updateInterestRate(double value) {
    setState(() {
      _interestRate = value;
      _interestRateController.text = value.toStringAsFixed(2);
    });
  }

  void _updateLoanTenure(double value) {
    setState(() {
      _loanTenure = value.toInt();
      _loanTenureController.text = value.toInt().toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    double emi = _calculateEMI();
    double totalPayment = _calculateTotalPayment();
    double totalInterest = _calculateTotalInterest();
    int tenureInMonths = _isYearlyTenure ? _loanTenure * 12 : _loanTenure;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Calculator'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Loan EMI Calculator',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Calculate your monthly loan payments',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            // Loan Amount
            const Text(
              'Loan Amount (₹)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _loanAmountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF1E3A8A)),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    _loanAmount = double.tryParse(value) ?? _loanAmount;
                  });
                }
              },
            ),
            const SizedBox(height: 10),
            Slider(
              value: _loanAmount.clamp(10000, 10000000),
              min: 10000,
              max: 10000000,
              divisions: 1000,
              label: '₹${_loanAmount.toInt()}',
              onChanged: _updateLoanAmount,
            ),
            const SizedBox(height: 20),
            
            // Interest Rate
            const Text(
              'Interest Rate (%)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _interestRateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                suffixText: '%',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF1E3A8A)),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    _interestRate = double.tryParse(value) ?? _interestRate;
                  });
                }
              },
            ),
            const SizedBox(height: 10),
            Slider(
              value: _interestRate.clamp(1.0, 25.0),
              min: 1.0,
              max: 25.0,
              divisions: 240,
              label: '${_interestRate.toStringAsFixed(2)}%',
              onChanged: _updateInterestRate,
            ),
            const SizedBox(height: 20),
            
            // Loan Tenure
            const Text(
              'Loan Tenure',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ChoiceChip(
                  label: const Text('Months'),
                  selected: !_isYearlyTenure,
                  selectedColor: const Color(0xFF1E3A8A),
                  onSelected: (selected) {
                    setState(() {
                      _isYearlyTenure = !selected;
                    });
                  },
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text('Years'),
                  selected: _isYearlyTenure,
                  selectedColor: const Color(0xFF1E3A8A),
                  onSelected: (selected) {
                    setState(() {
                      _isYearlyTenure = selected;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _loanTenureController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixText: _isYearlyTenure ? 'Years' : 'Months',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF1E3A8A)),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  setState(() {
                    _loanTenure = int.tryParse(value) ?? _loanTenure;
                  });
                }
              },
            ),
            const SizedBox(height: 10),
            Slider(
              value: _loanTenure.toDouble().clamp(1, _isYearlyTenure ? 30 : 360),
              min: 1,
              max: _isYearlyTenure ? 30 : 360,
              divisions: _isYearlyTenure ? 29 : 359,
              label: '$_loanTenure ${_isYearlyTenure ? 'Years' : 'Months'}',
              onChanged: _updateLoanTenure,
            ),
            const SizedBox(height: 30),
            
            // Results
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    'Monthly EMI',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${emi.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildResultCard('Total Payment', '₹${totalPayment.toStringAsFixed(0)}'),
                      _buildResultCard('Total Interest', '₹${totalInterest.toStringAsFixed(0)}'),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildResultCard('Tenure', '$tenureInMonths Months'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Amortization Schedule Preview
            const Text(
              'Amortization Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildAmortizationRow('Principal', '₹${_loanAmount.toStringAsFixed(0)}'),
                  const SizedBox(height: 10),
                  _buildAmortizationRow('Interest', '₹${totalInterest.toStringAsFixed(0)}'),
                  const SizedBox(height: 10),
                  _buildAmortizationRow('Total', '₹${totalPayment.toStringAsFixed(0)}'),
                  const SizedBox(height: 15),
                  LinearProgressIndicator(
                    value: _loanAmount / totalPayment,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1E3A8A)),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Principal', style: TextStyle(color: Color(0xFF1E3A8A))),
                      Text('Interest', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Apply for Loan Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Feature to apply for loan will be available soon!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Apply for Loan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildAmortizationRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(value),
      ],
    );
  }
}