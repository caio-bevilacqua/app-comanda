/// Grid de espaçamento em base 4/8pt. Sempre referenciar `AppSpacing.*`
/// em vez de valores numéricos soltos (`SizedBox(height: 12)` etc.).
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Breakpoint entre celular (garçom) e tablet (KDS da cozinha).
  static const double tabletBreakpoint = 720;
}
