import 'package:flutter/material.dart';
import 'dart:math';

class Financiamento extends StatefulWidget {
  const Financiamento({super.key});

  @override
  State<Financiamento> createState() => _FinanciamentoState();
}

class _FinanciamentoState extends State<Financiamento> {

  double financiamento = 0.0;
  double juros = 0.0;
  int parcelas = 0;
  double demais = 0.0;

  double valorFinal = 0.0;
  double valorParcela = 0.0;

  void calcular() {
    if (parcelas == 0) return;

    valorFinal =
        financiamento * pow((1 + (juros / 100)), parcelas) + demais;
    valorParcela = valorFinal / parcelas;

    setState(() {});
  }

  void mostrarResultado() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Resultado"),
        content: Text(
          "Total: R\$ ${valorFinal.toStringAsFixed(2)}\n"
          "Parcela: R\$ ${valorParcela.toStringAsFixed(2)}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/conta.png"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.white70,
                  BlendMode.lighten,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [

                const SizedBox(height: 40),

                // 🔥 LOGO ADICIONADO
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/logo.png"),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: const InputDecoration(
                    labelText: "Valor do financiamento",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      financiamento = double.tryParse(v) ?? 0,
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: const InputDecoration(
                    labelText: "Taxa de juros (%)",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      juros = double.tryParse(v) ?? 0,
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: const InputDecoration(
                    labelText: "Parcelas",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      parcelas = int.tryParse(v) ?? 0,
                ),

                const SizedBox(height: 20),

                TextField(
                  decoration: const InputDecoration(
                    labelText: "Taxas adicionais",
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      demais = double.tryParse(v) ?? 0,
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    calcular();
                    mostrarResultado();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightGreen,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    "Calcular",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                const SizedBox(height: 30),

                Text("Total: R\$ ${valorFinal.toStringAsFixed(2)}"),
                Text("Parcela: R\$ ${valorParcela.toStringAsFixed(2)}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}