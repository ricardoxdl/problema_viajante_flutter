import 'dart:math';

class Ciudad {
  final double x;
  final double y;

  Ciudad({required this.x, required this.y});

  factory Ciudad.random({double maxX = 300, double maxY = 300}) {
    final random = Random();
    return Ciudad(
      x: 15 + random.nextDouble() * (maxX - 30),
      y: 15 + random.nextDouble() * (maxY - 30),
    );
  }

  double calcularDistancia(Ciudad otra) {
    final dx = x - otra.x;
    final dy = y - otra.y;
    return sqrt(dx * dx + dy * dy);
  }
}
