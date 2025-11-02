import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});
  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  int gradientIndex = 0;
  final List<String> directions = [
    'Vertical',
    'Horizontal',
    'Left-Right',
    'Right-Left',
  ];

  void changeGradientDirection() {
    setState(() {
      gradientIndex = (gradientIndex + 1) % directions.length;
    });
  }

  Gradient getGradient() {
    switch (gradientIndex) {
      case 0:
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            colors[colorIndex]['color']!,
            Colors.white,
            colors[colorIndex]['color']!,
          ],
          stops: [0.0, 0.5, 1.0],
        );
      case 1:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colors[colorIndex]['color']!,
            Colors.white,
            colors[colorIndex]['color']!,
          ],
          stops: [0.0, 0.5, 1.0],
        );
      case 2:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors[colorIndex]['color']!,
            Colors.white,
            colors[colorIndex]['color']!,
          ],
          stops: [0.0, 0.5, 1.0],
        );
      case 3:
        return LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            colors[colorIndex]['color']!,
            Colors.white,
            colors[colorIndex]['color']!,
          ],
          stops: [0.0, 0.5, 1.0],
        );
      default:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colors[colorIndex]['color']!,
            Colors.white,
            colors[colorIndex]['color']!,
          ],
          stops: [0.0, 0.5, 1.0],
        );
    }
  }

  final List<Map<String, dynamic>> colors = [
    {
      'name': 'Red',
      'color': Color.fromRGBO(206, 10, 50, 1.0),
      'red': 206,
      'green': 10,
      'blue': 50,
    },
    {
      'name': 'Green',
      'color': Color.fromRGBO(69, 130, 41, 1.0),
      'red': 69,
      'green': 130,
      'blue': 41,
    },
    {
      'name': 'Blue',
      'color': Color.fromRGBO(33, 180, 246, 1.0),
      'red': 33,
      'green': 180,
      'blue': 246,
    },
  ];

  int colorIndex = 0;

  void changeColor() {
    setState(() {
      colorIndex = (colorIndex + 1) % colors.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: getGradient()),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: changeColor,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                foregroundColor: Colors.white,
              ),
              child: Text('Change Color'),
            ),
            SizedBox(height: 8),
            Text(
              ' Red: ${colors[colorIndex]['red']} Green: ${colors[colorIndex]['green']}  Blue: ${colors[colorIndex]['blue']}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 40),
            OutlinedButton(
              onPressed: changeGradientDirection,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                foregroundColor: Colors.white,
              ),
              child: Text('Change Direction'),
            ),

            SizedBox(height: 8),
            Text(
              ' Direction: ${directions[gradientIndex]}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
