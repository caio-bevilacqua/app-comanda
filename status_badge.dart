import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../shared/enums/comanda_status.dart';

/// Badge de status usado nas telas de comanda, cozinha (KDS) e caixa.
/// StatelessWidget puro — não conhece regra de negócio nem faz
/// chamada de rede; apenas recebe [status] via construtor.
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.status, super.key});

  final ComandaStatus status;

  Color get _color {
    switch (status) {
      case ComandaStatus.pronto:
        return AppColors.statusPronto;
      case ComandaStatus.preparando:
        return AppColors.statusPreparando;
      case ComandaStatus.atraso:
        return AppColors.statusAtraso;
      case ComandaStatus.cancelado:
        return AppColors.statusCancelado;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: AppRadius.pill,
      ),
      child: Text(
        status.label,
        style: AppTypography.badge,
      ),
    );
  }
}
