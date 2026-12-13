import 'package:flutter/material.dart';

/// Paleta de cores do app — nunca usar `Color(0x...)` direto em widgets.
/// Toda cor extraída do Figma (Variables/Styles) deve resolver para uma
/// constante aqui. Se não existir, criar a constante primeiro.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------
  // Cores institucionais (identidade da universidade)
  // ---------------------------------------------------------------------
  static const primary = Color(0xFF0B5D3B);
  static const primaryVariant = Color(0xFF083F28);
  static const onPrimary = Color(0xFFFFFFFF);

  // ---------------------------------------------------------------------
  // Cores semânticas de status (comanda / cozinha / KDS)
  // ---------------------------------------------------------------------
  static const statusPronto = Color(0xFF2E7D32); // verde
  static const statusPreparando = Color(0xFFF9A825); // amarelo
  static const statusAtraso = Color(0xFFC62828); // vermelho
  static const statusCancelado = Color(0xFF757575); // cinza

  // ---------------------------------------------------------------------
  // Superfícies e texto
  // ---------------------------------------------------------------------
  static const background = Color(0xFFF7F7F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFEDEDED);

  static const textPrimary = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF6B6B6B);
  static const textOnPrimary = Color(0xFFFFFFFF);

  // ---------------------------------------------------------------------
  // Feedback / bordas
  // ---------------------------------------------------------------------
  static const border = Color(0xFFE0E0E0);
  static const error = Color(0xFFB00020);
}
