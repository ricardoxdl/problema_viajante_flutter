import 'package:flutter/material.dart';
import 'package:problema_viajante/models/algoritmo_genetico.dart';
import 'package:problema_viajante/models/ciudad.dart';
import 'package:problema_viajante/models/poblacion.dart';
import 'package:problema_viajante/models/ruta_painter.dart';

void main() {
  runApp(const MaterialApp(home: VisualizadorTSP()));
}

class VisualizadorTSP extends StatefulWidget {
  const VisualizadorTSP({super.key});

  @override
  State<VisualizadorTSP> createState() => _VisualizadorTSPState();
}

class _VisualizadorTSPState extends State<VisualizadorTSP> {

  late AlgoritmoGenetico ga;
  late Poblacion poblacion;
  late List<Ciudad> ciudades;

  bool ejecutando = false;
  int generacionActual = 0;

  @override
  void initState() {
    super.initState();
    reiniciarSimulacion();
  }

  void reiniciarSimulacion() {
    ciudades = List.generate(
      200,
      (index) => Ciudad.random(maxX: 400, maxY: 600),
    );

    ga = AlgoritmoGenetico(ciudades: ciudades, tasaMut: 0.015);
    poblacion = Poblacion.inicial(1000, ciudades.length); 

    poblacion.evaluarPoblacion(ciudades);

    setState(() {
      generacionActual = 0;
      ejecutando = false;
    });
  }

  void iniciarEvolucion() async {
    setState(() {
      ejecutando = true;
    });

    while (ejecutando && generacionActual < 10000) {
  
      poblacion = ga.evolucionar(poblacion);

      setState(() {
        generacionActual++;
      });

      await Future.delayed(const Duration(milliseconds: 50));
    }

    setState(() {
      ejecutando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mejorIndividuo = poblacion.individuos.first;
    final mejorDistancia = mejorIndividuo.calcularFitnes(ciudades);

    return Scaffold(
      appBar: AppBar(title: const Text("Visualizador TSP")),
      body: Column(
        children: [
       
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Gen: $generacionActual/10000",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Distancia: ${mejorDistancia.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),

 
          Expanded(
            child: Center(
              child: Container(
                color: Colors.grey[200],
                width: double.infinity,
                height: double.infinity,
              
                child: CustomPaint(
                  painter: RutaPainter(
                    ciudades: ciudades,
                    mejorIndividuo: mejorIndividuo,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: reiniciarSimulacion,
            backgroundColor: Colors.red,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            onPressed: ejecutando
                ? () => setState(() => ejecutando = false)
                : iniciarEvolucion,
            child: Icon(ejecutando ? Icons.pause : Icons.play_arrow),
          ),
        ],
      ),
    );
  }
}
