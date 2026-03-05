# HistoryBook Flutter — Librería de Componentes

Librería de componentes UI en Flutter con enfoque **moderno y minimalista**.
Este proyecto mantiene paridad conceptual con:

- [HistoryBook Angular Material](https://github.com/rubenalvarado1987/history-book-angular-material)
- [HistoryBook React](https://react-history-book.vercel.app/)

## ✨ Qué incluye

- Catálogo de componentes reutilizables con estilo consistente.
- Dashboard de ejemplo con KPIs, gráficas y tabla de datos.
- Sistema de diseño basado en tokens (`AppColors`, radios, espaciado y tipografía).
- Layout responsive para móvil y desktop.

## 📦 Componentes UI (14)

| Componente | Widget | Descripción |
|---|---|---|
| Stats Card | `StatsCard` | Métricas con indicador de tendencia |
| Chart Card | `ChartCard` | Gráficos de línea, barra y donut |
| User Card | `UserCard` | Perfil de usuario con acciones |
| Alert Banner | `AlertBanner` | Mensajes de sistema dismissibles |
| Badge | `BadgeWidget` | Etiquetas de estado con variantes |
| Feature Card | `FeatureCard` | Tarjetas de características |
| Avatar | `AvatarWidget` | Representación visual de usuario |
| Button | `AppButton` | Botones con variantes y tamaños |
| Progress Bar | `ProgressBar` | Barras de progreso |
| Rating | `RatingWidget` | Calificación por estrellas |
| Input Field | `InputFieldWidget` | Campos de entrada con validación |
| Data Table | `DataTableWidget` | Tabla ordenable y responsive |
| Pagination | `PaginationWidget` | Controles de paginación |
| Stat Badge | `StatBadge` | Mini tarjetas de métricas |

## 🎨 Sistema de diseño

- **Colores**: paleta neutral + semantic colors (`success`, `warning`, `danger`, `info`).
- **Tipografía**: Inter vía `google_fonts`.
- **Espaciado**: base de 8px.
- **Bordes**: cards de 12px, controles de 8px.
- **Sombras**: sutiles para elevar superficie sin ruido visual.
- **Estética**: minimalista, limpia y orientada a dashboard.

## ✅ Requisitos

- Flutter SDK (stable)
- Dart SDK compatible con el proyecto (`>=3.2.0 <4.0.0`)
- Xcode (para iOS), Android Studio (para Android) según la plataforma objetivo

## 🚀 Inicio rápido

```bash
cd flutter-history-book
flutter pub get
flutter run
```

### Ejecutar en dispositivo específico

```bash
flutter devices
flutter run -d <device-id>
```

Ejemplo iOS:

```bash
flutter run -d 00008120-001C35042244A01E --no-pub
```

## 📱 Pantallas

| Pantalla | Descripción |
|---|---|
| Componentes | Catálogo completo con navegación por categorías + vista global |
| Dashboard | Vista ejecutiva con KPIs, gráficas, progreso, badges y tabla |

## 🏗️ Estructura del proyecto

```text
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── widgets/
│   ├── alert_banner.dart
│   ├── avatar_widget.dart
│   ├── badge_widget.dart
│   ├── button_widget.dart
│   ├── chart_card.dart
│   ├── data_table_widget.dart
│   ├── feature_card.dart
│   ├── input_field_widget.dart
│   ├── pagination_widget.dart
│   ├── progress_bar.dart
│   ├── rating_widget.dart
│   ├── stat_badge.dart
│   ├── stats_card.dart
│   └── user_card.dart
└── screens/
    ├── component_library_screen.dart
    └── dashboard_screen.dart
```

## 📦 Dependencias principales

```yaml
fl_chart: ^0.68.0
google_fonts: ^8.0.2
intl: ^0.18.1
```

## 🧪 Testing y CI

### Ejecutar tests localmente

```bash
flutter test
```

### Exportar resultados en formato JUnit XML

Instala una vez la utilidad:

```bash
dart pub global activate junitreport
```

Si usas zsh/macOS, agrega al `PATH` (una sola vez en `~/.zshrc`):

```bash
export PATH="$PATH:$HOME/.pub-cache/bin"
```

Recarga terminal:

```bash
source ~/.zshrc
```

Genera el reporte JUnit:

```bash
flutter test --machine | tojunit --output flutter_junit_test_results.xml
```

Archivo generado:

- `flutter_junit_test_results.xml`

Esto permite integrar resultados de tests con pipelines CI (GitHub Actions, Azure DevOps, GitLab CI, etc.).

## 🛠️ Troubleshooting rápido

- Si un dispositivo aparece como no soportado, verifica que la plataforma exista (`ios/`, `android/`, etc.).
- Si cambias dependencias: `flutter clean && flutter pub get`.
- Si falla en iOS: abre `ios/Runner.xcworkspace` y valida firma/certificados en Xcode.

## 🤝 Contribución

1. Crea una rama con tu cambio.
2. Mantén consistencia visual con `AppTheme` y `AppColors`.
3. Ejecuta el proyecto y valida que no haya overflows ni regresiones visuales.