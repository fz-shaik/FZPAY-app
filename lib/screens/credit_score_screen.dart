import 'package:flutter/material.dart';
import 'dart:math';

class CreditScoreScreen extends StatefulWidget {
  const CreditScoreScreen({super.key});

  @override
  State<CreditScoreScreen> createState() => _CreditScoreScreenState();
}

class _CreditScoreScreenState extends State<CreditScoreScreen>
    with TickerProviderStateMixin {
  late AnimationController _scoreController;
  late Animation<double> _scoreAnimation;
  late AnimationController _indicatorController;
  late Animation<double> _indicatorAnimation;

  final int _currentScore = 0;
  int _targetScore = 750; // Random score for demo
  String _scoreLevel = '';
  Color _scoreColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _generateRandomScore();
    _updateScoreLevel();
    
    _scoreController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _indicatorController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _scoreAnimation = Tween<double>(begin: 0, end: _targetScore.toDouble()).animate(
      CurvedAnimation(parent: _scoreController, curve: Curves.easeOutQuart),
    );
    
    _indicatorAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _indicatorController, curve: Curves.elasticOut),
    );
    
    // Start animations after a small delay
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scoreController.forward();
      _indicatorController.forward();
    });
  }

  void _generateRandomScore() {
    Random random = Random();
    _targetScore = 300 + random.nextInt(551); // Score between 300-850
  }

  void _updateScoreLevel() {
    if (_targetScore >= 750) {
      _scoreLevel = 'Excellent';
      _scoreColor = Colors.green;
    } else if (_targetScore >= 700) {
      _scoreLevel = 'Good';
      _scoreColor = Colors.lightGreen;
    } else if (_targetScore >= 650) {
      _scoreLevel = 'Fair';
      _scoreColor = Colors.orange;
    } else if (_targetScore >= 600) {
      _scoreLevel = 'Poor';
      _scoreColor = Colors.deepOrange;
    } else {
      _scoreLevel = 'Very Poor';
      _scoreColor = Colors.red;
    }
  }

  @override
  void dispose() {
    _scoreController.dispose();
    _indicatorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Credit Score'),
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
              'Your Credit Health',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Monitor and improve your credit score',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            // Credit Score Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Your Credit Score',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedBuilder(
                    animation: _scoreAnimation,
                    builder: (context, child) {
                      return Text(
                        _scoreAnimation.value.toInt().toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _scoreLevel,
                    style: TextStyle(
                      color: _scoreColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Score indicator
                  Container(
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.white30,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: AnimatedBuilder(
                      animation: _indicatorAnimation,
                      builder: (context, child) {
                        return LayoutBuilder(
                          builder: (context, constraints) {
                            return Stack(
                              children: [
                                // Background segments
                                Positioned.fill(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 300,
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(5),
                                              bottomLeft: Radius.circular(5),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 300,
                                        child: Container(
                                          color: Colors.deepOrange,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 50,
                                        child: Container(
                                          color: Colors.orange,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 100,
                                        child: Container(
                                          color: Colors.lightGreen,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 150,
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Colors.green,
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(5),
                                              bottomRight: Radius.circular(5),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Indicator
                                Positioned(
                                  left: (_indicatorAnimation.value * 
                                          (_targetScore - 300) / 550) *
                                      constraints.maxWidth,
                                  child: Container(
                                    width: 4,
                                    height: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('300', style: TextStyle(color: Colors.white, fontSize: 12)),
                      Text('850', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Score Factors
            const Text(
              'Key Factors Affecting Your Score',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            _buildScoreFactor('Payment History', 35, Icons.payment, Colors.green),
            const SizedBox(height: 15),
            _buildScoreFactor('Credit Utilization', 30, Icons.account_balance, Colors.lightGreen),
            const SizedBox(height: 15),
            _buildScoreFactor('Length of Credit', 15, Icons.access_time, Colors.orange),
            const SizedBox(height: 15),
            _buildScoreFactor('New Credit', 10, Icons.add, Colors.deepOrange),
            const SizedBox(height: 15),
            _buildScoreFactor('Credit Mix', 10, Icons.diversity_3, Colors.red),
            const SizedBox(height: 30),
            
            // Improvement Tips
            const Text(
              'Ways to Improve Your Score',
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
                  _buildTip('Pay bills on time', Icons.check_circle, Colors.green),
                  const SizedBox(height: 15),
                  _buildTip('Keep credit card balances low', Icons.account_balance_wallet, Colors.blue),
                  const SizedBox(height: 15),
                  _buildTip('Avoid opening too many new accounts', Icons.block, Colors.orange),
                  const SizedBox(height: 15),
                  _buildTip('Maintain a mix of credit types', Icons.diversity_3, Colors.purple),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Check Score Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Score updated successfully!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  // Reset and restart animations with new score
                  _scoreController.reset();
                  _indicatorController.reset();
                  _generateRandomScore();
                  _updateScoreLevel();
                  _scoreAnimation = Tween<double>(begin: 0, end: _targetScore.toDouble()).animate(
                    CurvedAnimation(parent: _scoreController, curve: Curves.easeOutQuart),
                  );
                  _scoreController.forward();
                  _indicatorController.forward();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Refresh Credit Score',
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

  Widget _buildScoreFactor(String title, int percentage, IconData icon, Color color) {
    return Container(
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
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                LinearProgressIndicator(
                  value: percentage / 100,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Text(
            '$percentage%',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String text, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}