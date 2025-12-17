

import 'package:problema_viajante/models/ciudad.dart';
import 'package:problema_viajante/models/individuo.dart';

class Poblacion {
  List<Individuo> individuos;

  Poblacion({required this.individuos});

  factory Poblacion.inicial(int tamanoPoblacion, int numCiudades) => Poblacion(
    individuos: List.generate(
      tamanoPoblacion,
      (index) => Individuo.random(numCiudades),
    ),
  );

  void evaluarPoblacion(List<Ciudad> ciudades) {
    for (Individuo i in individuos) {
      i.calcularFitnes(ciudades);
    }
    individuos.sort(
      (a, b) =>
          a.calcularFitnes(ciudades).compareTo(b.calcularFitnes(ciudades)),
    );
  }
}
