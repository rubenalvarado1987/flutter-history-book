# HistoryBook Flutter — Librería de Componentes

Una librería de componentes Flutter con diseño **Minimalista 2026**, equivalente al proyecto [Angular Material HistoryBook](https://github.com/rubenalvarado1987/history-book-angular-material) y al [React HistoryBook](https://react-history-book.vercel.app/).

## 📦 Componentes (15)

| Componente | Widget | Descripción |
|---|---|---|
| Stats Card | `StatsCard` | Métricas con indicadores de tendencia |
| Chart Card | `ChartCard` | Gráficos de línea, barra y donut |
| User Card | `UserCard` | Perfil de usuario con acciones |
| Alert Banner | `AlertBanner` | Mensajes de sistema dismissibles |
| Badge | `BadgeWidget` | Etiquetas de estado con variantes |
| Feature Card | `FeatureCard` | Tarjetas de características/beneficios |
| Avatar | `AvatarWidget` | Representación visual de usuarios |
| Button | `AppButton` | Botones con variantes y tamaños |
| Progress Bar | `ProgressBar` | Barras de progreso animadas |
| Rating | `RatingWidget` | Sistema de calificación por estrellas |
| Input Field | `InputFieldWidget` | Campos de entrada con validación |
| Data Table | `DataTableWidget` | Tabla de datos ordenable |
| Pagination | `PaginationWidget` | Controles de paginación |
| Stat Badge | `StatBadge` | Mini tarjetas de métricas |

## 🎨 Sistema de Diseño

- **Colores**: Grises neutros, success verde, warning ámbar, danger rojo, info azul
- **Tipografía**: Google Fonts Inter
- **Espaciado**: Grid de 8px
- **Bordes**: Cards 12px, botones/inputs 8px
- **Sombras**: Sutiles `rgba(0,0,0,0.04)`
- **Estética**: Minimalista, flat design 2026

## 🚀 Inicio rápido

```bash
cd flutter-history-book
flutter pub get
flutter run
```

## 📱 Pantallas

| Pantalla | Descripción |
|----------|-------------|
| Componentes | Librería completa con 15 tabs de navegación |
| Dashboard | Dashboard ejecutivo con KPIs y gráficos |

## 🏗️ Estructura del proyecto

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart        # AppColors + AppTheme
├── widgets/
│   ├── stats_card.dart
│   ├── chart_card.dart
│   ├── user_card.dart
│   ├── alert_banner.dart
│   ├── badge_widget.dart
│   ├── feature_card.dart
│   ├── avatar_widget.dart
│   ├── button_widget.dart
│   ├── progress_bar.dart
│   ├── rating_widget.dart
│   ├── input_field_widget.dart
│   ├── data_table_widget.dart
│   ├── pagination_widget.dart
│   └── stat_badge.dart
└── screens/
    ├── component_library_screen.dart
    └── dashboard_screen.dart
```

## 📦 Dependencias

```yaml
fl_chart: ^0.68.0        # Gráficos interactivos
google_fonts: ^6.2.1     # Tipografía Inter
intl: ^0.18.1            # Internacionalización
```s