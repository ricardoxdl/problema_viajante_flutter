import 'dart:math';

import 'package:problema_viajante/models/ciudad.dart';
import 'package:problema_viajante/models/individuo.dart';
import 'package:problema_viajante/models/poblacion.dart';

class AlgoritmoGenetico {
  final List<Ciudad> ciudades;
  final double tasaMut;

  AlgoritmoGenetico({required this.ciudades, this.tasaMut = 0.015});

  Poblacion evolucionar(Poblacion actual) {
    actual.evaluarPoblacion(ciudades);

    final mejores = actual.individuos.sublist(0, 5);

    List<Individuo> nuevaGeneracion = [...mejores];

    while (nuevaGeneracion.length < actual.individuos.length) {
      final padreA = _seleccionTorneo(actual);
      final padreB = _seleccionTorneo(actual);

      var hijos = _cruce(padreA, padreB);
      for (Individuo hijo in hijos) {
        if (nuevaGeneracion.length < actual.individuos.length) {
          _mutacion(hijo);
          nuevaGeneracion.add(hijo);
        }
      }
    }
    return Poblacion(individuos: nuevaGeneracion);
  }

  Individuo _seleccionTorneo(Poblacion p) {
    final random = Random();

    Set<Individuo> participantes = {};
    while (participantes.length < 10) {
      participantes.add(
        p.individuos.elementAt(random.nextInt(p.individuos.length)),
      );
    }
    Individuo mejorInd = participantes.elementAt(0);
    for (Individuo ind in participantes) {
      if (ind.calcularFitnes(ciudades) < mejorInd.calcularFitnes(ciudades)) {
        mejorInd = ind;
      }
    }
    return mejorInd;
  }

  List<Individuo> _cruce(Individuo padreA, Individuo padreB) {
    final r = Random();
    final ini = r.nextInt(padreA.genes.length);
    final fin = ini + 1 + r.nextInt(padreA.genes.length - ini);

    Individuo hijo1 = _generarHijo(padreA, padreB, ini, fin);
    Individuo hijo2 = _generarHijo(padreB, padreA, ini, fin);

    return [hijo1, hijo2];
  }

  Individuo _generarHijo(
    Individuo principal,
    Individuo relleno,
    int ini,
    int fin,
  ) {
    List<int> subGenA = principal.genes.sublist(ini, fin);
    final Set<int> genesEnA = subGenA.toSet();

    List<int> subGenB = [];
    for (int i = 0; i < principal.genes.length; i++) {
      int gen = relleno.genes[i];
      if (!genesEnA.contains(gen)) {
        subGenB.add(gen);
      }
    }
    int contadorA = 0;
    int contadorB = 0;
    List<int> nevoGenoma = List.generate(principal.genes.length, (index) {
      if (index < ini || (index >= fin)) {
        return subGenB[contadorB++];
      } else {
        return subGenA[contadorA++];
      }
    });
    return Individuo(nevoGenoma);
  }

  void _mutacion(Individuo ind) {
    if (ind.genes.length < 2) return;
    final r = Random();

    if (r.nextDouble() < tasaMut) {
      int indice1 = r.nextInt(ind.genes.length);
      int indice2 = r.nextInt(ind.genes.length);

      while (indice2 == indice1) {
        indice2 = r.nextInt(ind.genes.length);
      }

      int ini = min(indice1, indice2);
      int fin = max(indice1, indice2);

      List<int> lista = ind.genes;
      while (ini < fin) {
        final aux = lista[ini];
        lista[ini] = lista[fin];
        lista[fin] = aux;
        ini++;
        fin--;
      }
    }
  }
}
