import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'dart:math' as math;

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Futuristic Calculator',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.black,
        textTheme: TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> with TickerProviderStateMixin {
  String _expression = '';
  String _result = '';
  late AnimationController _danceController;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _danceController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _danceController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _expression = '';
        _result = '';
      } else if (buttonText == 'DEL') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (buttonText == '=') {
        if (_expression == '1+') {
          _result = 'hello Rusik';
        } else {
          try {
            Parser p = Parser();
            Expression exp = p.parse(_expression);
            ContextModel cm = ContextModel();
            double evalResult = exp.evaluate(EvaluationType.REAL, cm);
            _result = evalResult.toStringAsFixed(2).replaceAll(RegExp(r'\.0$'), '');
          } catch (e) {
            _result = 'Error';
          }
        }
      } else {
        _expression += buttonText;
      }
    });
  }

  Widget _buildButton(String text, {Color? color, int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: AnimatedBuilder(
          animation: _glowController,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: (color ?? Colors.cyan).withOpacity(0.3 + 0.3 * _glowController.value),
                    blurRadius: 15,
                    spreadRadius: 1,
                  ),
                ],
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    (color ?? Colors.cyan).withOpacity(0.8),
                    (color ?? Colors.blue).withOpacity(0.6),
                  ],
                ),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.all(20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: (color ?? Colors.cyan).withOpacity(0.7),
                      width: 1.5,
                    ),
                  ),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: (color ?? Colors.cyan).withOpacity(0.8),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                onPressed: () => _onButtonPressed(text),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDancingFigure() {
    return Container(
      height: 120,
      child: Center(
        child: AnimatedBuilder(
          animation: _danceController,
          builder: (context, child) {
            final danceValue = _danceController.value;
            return Stack(
              alignment: Alignment.center,
              children: [
                // Body
                Transform.translate(
                  offset: Offset(0, math.sin(danceValue * math.pi * 4) * 5),
                  child: Container(
                    width: 60,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.cyan.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                // Head
                Transform.translate(
                  offset: Offset(
                    math.sin(danceValue * math.pi * 2) * 15,
                    -40 + math.cos(danceValue * math.pi * 3) * 5,
                  ),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                // Arms
                Transform.rotate(
                  angle: math.sin(danceValue * math.pi * 2) * 0.5,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Left arm
                      Transform.rotate(
                        angle: math.sin(danceValue * math.pi * 4) * 0.8,
                        child: Container(
                          width: 50,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      // Right arm
                      Transform.rotate(
                        angle: -math.sin(danceValue * math.pi * 4) * 0.8,
                        child: Container(
                          width: 50,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Legs
                Transform.translate(
                  offset: Offset(0, 40),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Left leg
                      Transform.rotate(
                        angle: math.sin(danceValue * math.pi * 3) * 0.6,
                        child: Container(
                          width: 15,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      // Right leg
                      Transform.rotate(
                        angle: -math.sin(danceValue * math.pi * 3) * 0.6,
                        child: Container(
                          width: 15,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Display area with futuristic design
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.9),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.cyan.withOpacity(0.8),
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _result,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.cyan.withOpacity(0.8),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Buttons
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Row(children: [
                    _buildButton('C', color: Colors.red),
                    _buildButton('DEL', color: Colors.orange),
                    _buildButton('(', color: Colors.purple),
                    _buildButton(')', color: Colors.purple),
                    _buildButton('/', color: Colors.blue),
                  ]),
                  Row(children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('*', color: Colors.blue),
                  ]),
                  Row(children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('-', color: Colors.blue),
                  ]),
                  Row(children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('+', color: Colors.blue),
                  ]),
                  Row(children: [
                    _buildButton('0', flex: 2),
                    _buildButton('.'),
                    _buildButton('=', color: Colors.green),
                  ]),
                ],
              ),
            ),
            // Dancing figure
            _buildDancingFigure(),
          ],
        ),
      ),
    );
  }
}