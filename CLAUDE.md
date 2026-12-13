# CLAUDE.md — Regras de Design System para Integração Figma MCP

> **Nota de contexto:** este repositório ainda não contém código-fonte implementado — apenas as especificações funcionais/técnicas (`Comanda.md`, `Prototipo.md`) que definem stack, schema de banco e wireframes textuais. Este documento define as **convenções alvo** que o código gerado (via Figma MCP ou manualmente) deve seguir a partir de agora, para que a integração Figma → código produza artefatos consistentes desde o primeiro componente.

Stack definida nas specs: **Flutter** (app mobile) + **Laravel 12** (API, DDD/Clean Architecture). As regras abaixo cobrem principalmente o lado Flutter, que é o que consome design tokens/componentes vindos do Figma.

---

## 1. Token Definitions (Design Tokens)

**Onde ficam:** `lib/core/theme/`

```text
lib/core/theme/
    app_colors.dart       // paleta de cores (semânticas + institucionais)
    app_typography.dart   // escala tipográfica
    app_spacing.dart      // grid de espaçamento (4/8pt)
    app_radius.dart        // raios de borda
    app_theme.dart         // ThemeData final (light/dark se aplicável)
```

**Formato:** classes Dart com constantes estáticas (não JSON/YAML), para que o Flutter Analyzer valide em tempo de compilação.

```dart
// app_colors.dart
class AppColors {
  AppColors._();

  // Cores institucionais (identidade da universidade)
  static const primary = Color(0xFF0B5D3B);
  static const primaryVariant = Color(0xFF083F28);

  // Cores semânticas de status (comanda/cozinha)
  static const statusPronto = Color(0xFF2E7D32);   // verde
  static const statusPreparando = Color(0xFFF9A825); // amarelo
  static const statusAtraso = Color(0xFFC62828);    // vermelho

  static const background = Color(0xFFF7F7F7);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF6B6B6B);
}
```

**Transformação Figma → código:** ao usar o Figma MCP (`get_variable_defs`, `get_design_context`), mapear **Variables/Styles do Figma 1:1** para essas classes — nunca inserir hex direto em widgets. Toda cor, espaçamento ou tipografia extraída de um node do Figma deve resolver para uma constante já existente em `app_colors.dart` / `app_spacing.dart` / `app_typography.dart`; se não existir, criar a constante primeiro, depois usá-la.

**Regra:** proibido "magic numbers" de cor/espaçamento em widgets — sempre referenciar via `AppColors.*`, `AppSpacing.*`, `AppTypography.*`.

---

## 2. Component Library

**Onde ficam:** `lib/widgets/` (componentes genéricos e reutilizáveis) e `lib/features/<feature>/widgets/` (componentes específicos de uma tela).

```text
lib/widgets/
    buttons/
        primary_button.dart
        icon_action_button.dart
    cards/
        comanda_card.dart
        produto_card.dart
    status/
        status_badge.dart      // verde/amarelo/vermelho
    inputs/
        app_text_field.dart
```

**Arquitetura de componente:** `StatelessWidget` sempre que possível; estado local mínimo via `StatefulWidget` só quando não há como subir para um controller/provider. Nenhum componente de `lib/widgets/` deve conhecer regra de negócio ou fazer chamada de rede — apenas recebe dados via construtor e emite callbacks.

```dart
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.status, super.key});
  final ComandaStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      ComandaStatus.pronto => AppColors.statusPronto,
      ComandaStatus.preparando => AppColors.statusPreparando,
      ComandaStatus.atraso => AppColors.statusAtraso,
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm, vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.pill),
      child: Text(status.label, style: AppTypography.badge),
    );
  }
}
```

**Documentação/catálogo:** não há Storybook em Flutter. Usar uma tela interna `lib/dev/component_gallery.dart` (acessível só em build debug) listando todos os widgets de `lib/widgets/` — serve como referência visual ao trazer novos componentes do Figma.

**Convenção de nomes de arquivo do Figma MCP:** ao gerar código a partir de um node chamado, por exemplo, `Card/Comanda/Default`, o componente Dart correspondente deve se chamar `ComandaCard` em `lib/widgets/cards/comanda_card.dart` — nome do arquivo em `snake_case`, classe em `PascalCase`, refletindo a hierarquia do Figma (não o texto solto do node).

---

## 3. Frameworks & Libraries

| Camada | Tecnologia |
|---|---|
| Mobile UI | **Flutter** (Dart) |
| Gerência de estado | a definir — recomendado `Riverpod` ou `Bloc` (não usar `setState` global) |
| Backend API | **Laravel 12**, DDD + Clean Architecture |
| Realtime | WebSocket / Laravel Echo / Socket.io |
| Build/bundler mobile | Flutter build tool padrão (`flutter build apk/ios`) |
| Build backend | Composer + Artisan |

Não há framework CSS (Tailwind/Styled Components) porque a UI é Flutter nativo — todo "CSS" equivalente é `ThemeData` + os arquivos de tokens da seção 1.

---

## 4. Asset Management

**Onde ficam:** `assets/` na raiz do projeto Flutter, referenciado no `pubspec.yaml`:

```text
assets/
    images/
        logo_universidade.png
        placeholders/
    icons/
    lottie/        // se houver animações
```

```yaml
# pubspec.yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

**Otimização:** exportar imagens do Figma em múltiplas densidades (`1x`, `2x`, `3x`) usando `Figma:download_assets`, salvando em `assets/images/2.0x/`, `assets/images/3.0x/` conforme convenção nativa do Flutter. Preferir **SVG → vetor** (`flutter_svg`) para ícones e ilustrações simples; usar PNG/WebP apenas para fotos (ex.: fotos de produtos do cardápio).

**CDN:** imagens de produtos (fotos de pratos, cadastradas via app) não ficam no bundle — são servidas pela API Laravel/S3-compatível e carregadas via `CachedNetworkImage`, nunca embutidas como asset estático.

---

## 5. Icon System

**Onde ficam:** `assets/icons/` (SVGs individuais) + wrapper `lib/core/icons/app_icons.dart`.

```dart
class AppIcons {
  AppIcons._();
  static const comanda = 'assets/icons/comanda.svg';
  static const cozinha = 'assets/icons/cozinha.svg';
  static const pagamento = 'assets/icons/pagamento.svg';
}
```

**Convenção de nomes:** `snake_case`, nome semântico da função (não do desenho) — ex. `status_pronto.svg`, não `check_circle_green.svg`. Isso mantém o nome estável mesmo se o ícone visual mudar.

**Uso em componentes:**
```dart
SvgPicture.asset(AppIcons.comanda, colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn))
```

Ícones de terceiros (ex. Material Icons para ações genéricas como voltar/fechar) podem usar `Icons.*` diretamente; ícones de domínio (comanda, cozinha, estoque) sempre vêm do Figma via `AppIcons`.

---

## 6. Styling Approach

- **Metodologia:** `ThemeData` centralizado em `app_theme.dart`; nenhum widget define `TextStyle`/`Color` "solto" — sempre herda de `Theme.of(context)` ou das constantes de tokens.
- **Estilos globais:** definidos uma vez em `AppTheme.light()` (e `AppTheme.dark()` se dark mode for suportado) e injetados no `MaterialApp(theme: ...)`.
- **Responsividade:** Flutter não tem breakpoints CSS — usar `LayoutBuilder`/`MediaQuery` com constantes de breakpoint em `app_spacing.dart` (ex. `AppSpacing.tabletBreakpoint = 720`), já que o app deve rodar tanto em celular do garçom quanto em tablet da cozinha (KDS).
- **Acessibilidade (WCAG, exigência institucional):** contraste mínimo AA validado nos tokens de cor da seção 1; todo `Text` com tamanho mínimo legível definido em `app_typography.dart`; nenhuma informação de status transmitida só por cor (o badge de status sempre inclui texto, não só a cor verde/amarelo/vermelho).

---

## 7. Project Structure

```text
lib/
    core/              // tokens, theme, ícones, constantes globais
    shared/             // utilitários e extensões compartilhadas
    widgets/            // componentes de UI genéricos (design system)
    features/
        login/
        dashboard/
        produtos/
        clientes/
        comandas/
        cozinha/
        caixa/
        estoque/
        relatorios/
    services/           // clientes de API, integrações
    repositories/       // acesso a dados por feature
```

Cada pasta em `features/<nome>/` segue o mesmo padrão interno:
```text
features/comandas/
    widgets/       // componentes específicos da feature
    screens/       // telas (ex. tela de comanda, seção 3 do Prototipo.md)
    controllers/   // estado (Riverpod/Bloc)
    models/        // DTOs locais
```

**Regra de importação Figma → feature:** um componente extraído do Figma só vai para `lib/widgets/` se for reutilizado em ≥2 features; caso contrário, fica em `features/<feature>/widgets/`.

---

## Checklist ao integrar um novo design do Figma via MCP

1. Rodar `Figma:get_design_context` no node selecionado.
2. Mapear cada cor/espaçamento/fonte retornado para um token existente (seção 1); criar token novo só se realmente não existir.
3. Verificar se já existe componente equivalente em `lib/widgets/` antes de gerar um novo.
4. Nomear o widget gerado em `PascalCase` espelhando a hierarquia de nomes do Figma.
5. Exportar assets via `Figma:download_assets` nas densidades `1x/2x/3x` para `assets/images/`.
6. Não deixar nenhum valor de cor/tamanho hardcoded no widget final — só referências a `AppColors`/`AppSpacing`/`AppTypography`.
7. Validar contraste (WCAG AA) antes de finalizar, dado o requisito de acessibilidade institucional (seção 7 do `Comanda.md`).
