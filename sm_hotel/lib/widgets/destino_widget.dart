import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reserva_provider.dart';

class Destino extends StatefulWidget {
  final String nome;
  final String img;
  final int valord;
  final int valorp;

  const Destino(this.nome, this.img, this.valord, this.valorp, {Key? key}) : super(key: key);

  @override
  State<Destino> createState() => _DestinoState();
}

class _DestinoState extends State<Destino> {
  int diarias = 1;
  int acompanhantes = 1;
  String formaPagamento = 'Cartão'; // padrão
  double total = 0;

  void calcularTotal() {
    double valorBase = (widget.valord + widget.valorp).toDouble();
    double valor = valorBase * diarias * acompanhantes;

    if (formaPagamento.toLowerCase() == 'pix') {
      valor *= 0.9; // 10% de desconto
    }

    setState(() {
      total = valor;
    });

    // Adiciona a reserva no provider
    final reservasProvider = Provider.of<ReservaProvider>(context, listen: false);
    reservasProvider.adicionarReserva(
      Reserva(
        destino: widget.nome,
        imagem: widget.img,
        diarias: diarias,
        acompanhantes: acompanhantes,
        formaPagamento: formaPagamento,
        total: total,
      ),
    );
  }

  void limparCampos() {
    setState(() {
      diarias = 1;
      acompanhantes = 1;
      formaPagamento = 'Cartão';
      total = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.nome, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Image.asset(widget.img, height: 150, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 8),

            // Diárias
            Row(
              children: [
                const Text("Diárias: "),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (diarias > 1) {
                      setState(() => diarias--);
                    }
                  },
                ),
                Text('$diarias'),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() => diarias++);
                  },
                ),
              ],
            ),

            // Acompanhantes
            Row(
              children: [
                const Text("Acompanhantes: "),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (acompanhantes > 1) {
                      setState(() => acompanhantes--);
                    }
                  },
                ),
                Text('$acompanhantes'),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() => acompanhantes++);
                  },
                ),
              ],
            ),

            // Forma de pagamento
            Row(
              children: [
                const Text("Pagamento: "),
                DropdownButton<String>(
                  value: formaPagamento,
                  items: <String>['Cartão', 'Boleto', 'Pix'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        formaPagamento = value;
                      });
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Botões calcular e limpar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: calcularTotal,
                  child: const Text("Calcular valor total"),
                ),
                ElevatedButton(
                  onPressed: limparCampos,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Limpar"),
                ),
              ],
            ),

            // Mostrar total
            if (total > 0)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "Total: R\$ ${total.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
