---
name: flutter-ui-design
description: Flutter UI, theming, typography, layout and accessibility guidelines. Use when building or restyling Flutter screens/widgets, ThemeData, colors, fonts, or when checking accessibility.
---

# Flutter UI design

## Theming (Material 3)
- One centralized `ThemeData`; provide both `theme` and `darkTheme`, `themeMode` controlled by a Riverpod provider (light / dark / system)
- Palette from `ColorScheme.fromSeed(seedColor: ..., brightness: ...)`
- Customize components via component themes (`appBarTheme`, `cardTheme`, `elevatedButtonTheme`, ...), not per-widget styling
- Custom design tokens via `ThemeExtension<T>` (implement `copyWith` and `lerp`, register in `extensions`)
- State-dependent styles via `WidgetStateProperty.resolveWith`
- Text styles from `Theme.of(context).textTheme`; custom fonts via `google_fonts` in a `TextTheme`; max 2 font families

## Visual style (default, unless the project defines its own)
- Clear typographic hierarchy (hero text, section headlines, emphasized keywords)
- Soft multi-layer shadows on cards; subtle "glow" on interactive elements
- Subtle noise texture on the main background
- Icons to support navigation and meaning
- Color hierarchy primary / secondary / accent, roughly 60-30-10

## Layout
- Responsive with `LayoutBuilder` / `MediaQuery`; must work on mobile and web
- `Expanded` to fill, `Flexible` to shrink (don't mix them in the same Row/Column), `Wrap` for overflow
- `SingleChildScrollView` for fixed-size content larger than the viewport; `.builder` constructors for long lists/grids
- `OverlayPortal` for dropdowns/tooltips on top of everything

## Images
- Declare assets in `pubspec.yaml`; `Image.asset` for local
- `Image.network` always with `loadingBuilder` and `errorBuilder`; `cached_network_image` when caching is needed

## Accessibility
- WCAG 2.1 contrast: ≥ 4.5:1 normal text, ≥ 3:1 large text
- Verify the UI with large system font scaling
- `Semantics` labels on non-text interactive elements
- Body line height 1.4–1.6x; no all-caps for long text
