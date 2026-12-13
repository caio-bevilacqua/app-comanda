/// Status visual de uma comanda/pedido no fluxo operacional
/// (ver seção 3 do Comanda.md e coluna `status` de `itens_comanda`
/// no Prototipo.md).
enum ComandaStatus {
  pronto,
  preparando,
  atraso,
  cancelado;

  /// Texto exibido junto ao badge — status nunca é transmitido só por
  /// cor (exigência WCAG, seção 6 do CLAUDE.md).
  String get label {
    switch (this) {
      case ComandaStatus.pronto:
        return 'Pronto';
      case ComandaStatus.preparando:
        return 'Preparando';
      case ComandaStatus.atraso:
        return 'Atrasado';
      case ComandaStatus.cancelado:
        return 'Cancelado';
    }
  }
}
