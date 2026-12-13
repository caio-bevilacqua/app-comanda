import 'package:flutter/material.dart';

/// Raios de borda padronizados. Usar `AppRadius.*` em vez de
/// `BorderRadius.circular(n)` com valores mágicos.
class AppRadius {
  AppRadius._();

  static const double smValue = 4;
  static const double mdValue = 8;
  static const double lgValue = 16;

  static final sm = BorderRadius.circular(smValue);
  static final md = BorderRadius.circular(mdValue);
  static final lg = BorderRadius.circular(lgValue);

  /// Usado em badges de status (formato "pill").
  static final pill = BorderRadius.circular(999);
}
