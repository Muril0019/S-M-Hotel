import 'package:flutter/material.dart';

class Reserva {
  final String destino;
  final String imagem;
  final double total;
  final String formaPagamento;
  final int diarias;
  final int acompanhantes;

  Reserva({
    required this.destino,
    required this.imagem,
    required this.total,
    required this.formaPagamento,
    required this.diarias,
    required this.acompanhantes,
  });
}

class ReservaProvider extends ChangeNotifier {
  final List<Reserva> _reservas = [];

  List<Reserva> get reservas => List.unmodifiable(_reservas);

  void adicionarReserva(Reserva reserva) {
    _reservas.add(reserva);
    notifyListeners();
  }

  // ✅ Adiciona este método aqui:
  void removerReserva(Reserva reserva) {
    _reservas.remove(reserva);
    notifyListeners();
  }

  void limparReservas() {
    _reservas.clear();
    notifyListeners();
  }

  double get totalGeral {
    return _reservas.fold(0.0, (sum, r) => sum + r.total);
  }
}
