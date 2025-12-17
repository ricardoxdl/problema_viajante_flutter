

import 'package:problema_viajante/models/ciudad.dart';

class Individuo {
  final List<int> genes;
  double? _fitness;

  Individuo(this.genes);

  factory Individuo.random(int numCiudad) {
    final genes = List.generate(numCiudad, (index) => index);
    genes.shuffle();
    return Individuo(genes);
  }

  double calcularFitnes(List<Ciudad> ciudades) {
    if (_fitness != null) {
      return _fitness!;
    }

    double distanciaTotal = 0;
    for (int i = 0; i < genes.length; i++) {
      final ciudadA = ciudades[genes[i]];
      final ciudadB = ciudades[genes[(i + 1) % genes.length]];
      distanciaTotal += ciudadA.calcularDistancia(ciudadB);
    }
    _fitness = distanciaTotal;
    return _fitness!;
  }
}
