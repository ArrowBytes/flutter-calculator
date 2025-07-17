import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brutalist Calculator',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF181818),
        fontFamily: 'RobotoMono',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>
    with SingleTickerProviderStateMixin {
  String userInput = '';
  String answer = '0';

  late AnimationController _resultController;
  late Animation<double> _resultAnimation;

  final List<String> buttons = [
    'C', '+/-', '%', 'DEL',
    '7', '8', '9', '/',
    '4', '5', '6', 'x',
    '1', '2', '3', '-',
    '0', '.', '=', '+',
  ];

  @override
  void initState() {
    super.initState();
    _resultController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _resultAnimation = CurvedAnimation(
      parent: _resultController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _resultController.dispose();
    super.dispose();
  }

  void _onButtonPressed(String text) {
    setState(() {
      if (text == 'C') {
        userInput = '';
        answer = '0';
      } else if (text == 'DEL') {
        if (userInput.isNotEmpty) {
          userInput = userInput.substring(0, userInput.length - 1);
        }
      } else if (text == '=') {
        _calculateResult();
      } else if (text == '+/-') {
        if (userInput.isNotEmpty && !userInput.startsWith('-')) {
          userInput = '-$userInput';
        } else if (userInput.startsWith('-')) {
          userInput = userInput.substring(1);
        }
      } else {
        userInput += text;
      }
    });
  }

  void _calculateResult() {
    String finalInput = userInput.replaceAll('x', '*');
    try {
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      answer = eval.toString();
      _resultController.forward(from: 0);
    } catch (e) {
      answer = 'Error';
      _resultController.forward(from: 0);
    }
  }

  bool _isOperator(String x) {
    return ['/', 'x', '-', '+', '='].contains(x);
  }

  Color _buttonColor(String x) {
    if (x == 'C') return const Color(0xFF232323);
    if (x == 'DEL') return const Color(0xFF232323);
    if (x == '=') return Colors.white;
    if (_isOperator(x)) return const Color(0xFF232323);
    return const Color(0xFF181818);
  }

  Color _textColor(String x) {
    if (x == '=') return Colors.black;
    if (_isOperator(x) || x == 'C' || x == 'DEL') return Colors.white;
    return Colors.white70;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                color: const Color(0xFF181818),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AnimatedOpacity(
                      opacity: userInput.isEmpty ? 0.3 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        userInput.isEmpty ? '0' : userInput,
                        style: const TextStyle(
                          fontSize: 32,
                          color: Colors.white70,
                          fontFamily: 'RobotoMono',
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ScaleTransition(
                      scale: _resultAnimation,
                      child: Text(
                        answer,
                        style: const TextStyle(
                          fontSize: 48,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'RobotoMono',
                          letterSpacing: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Buttons
            Expanded(
              flex: 5,
              child: Container(
                color: const Color(0xFF181818),
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return AnimatedButton(
                      label: buttons[index],
                      color: _buttonColor(buttons[index]),
                      textColor: _textColor(buttons[index]),
                      onTap: () => _onButtonPressed(buttons[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedButton extends StatefulWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  const AnimatedButton({
    super.key,
    required this.label,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 80),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 0.08,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.zero,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 2,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(color: const Color(0xFF232323), width: 1),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: TextStyle(
                fontSize: 24,
                color: widget.textColor,
                fontWeight: FontWeight.w700,
                fontFamily: 'RobotoMono',
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
