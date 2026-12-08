import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class GamaeScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<GamaeScreenPage> createState() => _GamaeScreenPageState();
}

class _GamaeScreenPageState extends State<GamaeScreenPage> {
  final Random _random = Random();
  static const int _maxRounds = 10;
  late int _leftNumber;
  late int _rightNumber;
  int _correctCount = 0;
  int _incorrectCount = 0;
  int _totalClicks = 0;
  bool _isGameOver = false;
  bool _showResults = false;

  @override
  void initState() {
    super.initState();
    _generatePair();
  }

  void _generatePair() {
    int first = _random.nextInt(100);
    int second = _random.nextInt(100);
    while (first == second) {
      second = _random.nextInt(100);
    }
    setState(() {
      _leftNumber = first;
      _rightNumber = second;
    });
  }

  void _handleSelection(int selectedNumber, int otherNumber) {
    if (_isGameOver) return;

    setState(() {
      if (selectedNumber > otherNumber) {
        _correctCount++;
      } else {
        _incorrectCount++;
      }
      _totalClicks++;
      if (_totalClicks == _maxRounds) {
        _isGameOver = true;
      }
    });

    if (!_isGameOver) {
      _generatePair();
    }
  }

  void _resetGame() {
    setState(() {
      _correctCount = 0;
      _incorrectCount = 0;
      _totalClicks = 0;
      _isGameOver = false;
      _showResults = false;
    });
    _generatePair();
  }

  String _getResultMessage() {
    if (_correctCount > _incorrectCount) {
      return 'You Won';
    } else if (_correctCount < _incorrectCount) {
      return 'You Lose';
    } else {
      return 'It\'s a Tie!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Number Generator",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                'Pick the greater number (1 - 100)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              Text(
                _isGameOver
                    ? 'Game Completed($_maxRounds/$_maxRounds)'
                    : 'Round:${_totalClicks + 1}/$_maxRounds',
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNumberButton(
                    number: _leftNumber,
                    onTap: () => _handleSelection(_leftNumber, _rightNumber),
                  ),
                  _buildNumberButton(
                    number: _rightNumber,
                    onTap: () => _handleSelection(_rightNumber, _leftNumber),
                  ),
                ],
              ),
              if (_isGameOver && !_showResults)
                ElevatedButton(
                  onPressed: () => setState(() => _showResults = true),
                  child: const Text('Show Result'),
                ),
              if (_showResults)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400, width: 1.5),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Result',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Correct: $_correctCount',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.green,
                          fontWeight: .w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Incorrect: $_incorrectCount',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.red,
                          fontWeight: .w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _getResultMessage(),
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: .bold,
                          color: _correctCount == _incorrectCount
                              ? Colors.blue.shade800
                              : _correctCount > _incorrectCount
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _resetGame,
                        icon: const Icon(Icons.refresh),
                        label: const Text(
                          'Reset Game',
                          style: TextStyle(fontSize: 18),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberButton({
    required int number,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 120,
      height: 120,
      child: ElevatedButton(
        onPressed: _isGameOver ? null : onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
            side: const BorderSide(color: Colors.black87, width: 1),
          ),
          backgroundColor: Colors.grey,
          foregroundColor: Colors.black54,
          elevation: 4,
        ),
        child: Text(
          '$number',
          style: const TextStyle(fontSize: 32, fontWeight: .bold),
        ),
      ),
    );
  }
}
