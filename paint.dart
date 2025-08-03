import 'package:flutter/material.dart';

void main() {
  runApp(PaintApp());
}

class PaintApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Paint App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PaintHomePage(),
    );
  }
}

class PaintHomePage extends StatefulWidget {
  @override
  _PaintHomePageState createState() => _PaintHomePageState();
}

class _PaintHomePageState extends State<PaintHomePage> {
  List<Stroke> _strokes = [];
  Color _selectedColor = Colors.blue;
  bool _isFillMode = false;
  bool _showColorPicker = false;

  final List<Color> _colors = [
    Colors.red, Colors.blue, Colors.green, Colors.black, Colors.purple,
    Colors.orange, Colors.pink, Colors.yellow, Colors.cyan, Colors.brown,
    Colors.grey, Colors.lime,
  ];

  void _startStroke(DragStartDetails details) {
    final x = details.localPosition.dx;
    final y = details.localPosition.dy;

    if (_isFillMode) {
      _fillShape(x, y);
      return;
    }

    setState(() {
      _strokes.add(Stroke(Path()..moveTo(x, y), _selectedColor, false));
    });
  }

  void _moveStroke(DragUpdateDetails details) {
    if (_isFillMode) return;

    setState(() {
      if (_strokes.isNotEmpty) {
        _strokes.last.path.lineTo(details.localPosition.dx, details.localPosition.dy);
      }
    });
  }

  void _endStroke(DragEndDetails details) {
    setState(() {});
  }

  void _clearCanvas() {
    setState(() {
      _strokes.clear();
    });
  }

  void _fillShape(double x, double y) {
    setState(() {
      if (_strokes.isNotEmpty) {
        _strokes.last.color = _selectedColor;
        _strokes.last.filled = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Paint App')),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'images/Paint.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.format_color_fill, color: _selectedColor),
                    iconSize: 50,
                    onPressed: () {
                      setState(() {
                        _isFillMode = !_isFillMode;
                        _showColorPicker = false;
                      });
                    },
                  ),
                  SizedBox(width: 150),
                  IconButton(
                    icon: Icon(Icons.color_lens, color: _selectedColor),
                    iconSize: 50,
                    onPressed: () {
                      setState(() {
                        _showColorPicker = !_showColorPicker;
                        _isFillMode = false;
                      });
                    },
                  ),
                  SizedBox(width: 150),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.grey),
                    iconSize: 50,
                    onPressed: _clearCanvas,
                  ),
                ],
              ),
              Spacer(),
              if (_showColorPicker || _isFillMode)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 5,
                  runSpacing: 5,
                  children: _colors.map((color) => _buildColorButton(color)).toList(),
                ),
              Spacer(),
              Expanded(
                flex: 20,
                child: GestureDetector(
                  onPanStart: _startStroke,
                  onPanUpdate: _moveStroke,
                  onPanEnd: _endStroke,
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: CustomPaint(
                      painter: DrawingPainter(_strokes),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorButton(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColor = color;
          _showColorPicker = false;
          _isFillMode = false;
        });
      },
      child: Container(
        margin: EdgeInsets.all(5),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
      ),
    );
  }
}

class Stroke {
  Path path;
  Color color;
  bool filled;
  Stroke(this.path, this.color, this.filled);
}

class DrawingPainter extends CustomPainter {
  final List<Stroke> strokes;

  DrawingPainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      final paint = Paint()
        ..strokeWidth = 5
        ..color = stroke.color
        ..style = stroke.filled ? PaintingStyle.fill : PaintingStyle.stroke;

      canvas.drawPath(stroke.path, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
