import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reserva_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reservasProvider = Provider.of<ReservaProvider>(context);
    final reservas = reservasProvider.reservas;
    final totalGeral = reservasProvider.totalGeral;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: Colors.blueAccent,
      ),
      body: reservas.isEmpty
          ? const Center(child: Text("Nenhuma reserva adicionada"))
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: reservas.length,
                      itemBuilder: (context, index) {
                        final r = reservas[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                r.imagem,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(
                              r.destino,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              "${r.diarias} diárias, ${r.acompanhantes} acompanhantes\nForma: ${r.formaPagamento}",
                            ),
                            trailing: Text("R\$ ${r.total}"),
                          ),
                        );
                      },
                    ),
                  ),
                  const Divider(),
                  Text(
                    "Total geral a pagar: R\$ $totalGeral",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      reservasProvider.limparReservas();
                      Navigator.pop(context);
                    },
                    child: const Text("Finalizar compra"),
                  ),
                ],
              ),
            ),
    );
  }
}
