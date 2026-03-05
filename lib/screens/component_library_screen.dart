import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/stats_card.dart';
import '../widgets/chart_card.dart';
import '../widgets/user_card.dart';
import '../widgets/alert_banner.dart';
import '../widgets/badge_widget.dart';
import '../widgets/feature_card.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/button_widget.dart';
import '../widgets/progress_bar.dart';
import '../widgets/rating_widget.dart';
import '../widgets/input_field_widget.dart';
import '../widgets/data_table_widget.dart';
import '../widgets/pagination_widget.dart';
import '../widgets/stat_badge.dart';

class _ComponentTab {
  final String id;
  final String label;
  final IconData icon;

  const _ComponentTab({required this.id, required this.label, required this.icon});
}

class ComponentLibraryScreen extends StatefulWidget {
  const ComponentLibraryScreen({super.key});

  @override
  State<ComponentLibraryScreen> createState() => _ComponentLibraryScreenState();
}

class _ComponentLibraryScreenState extends State<ComponentLibraryScreen>
    with SingleTickerProviderStateMixin {
  String _selectedTab = 'all';
  int _currentPage = 1;

  final List<_ComponentTab> _tabs = const [
    _ComponentTab(id: 'all', label: 'Todos', icon: Icons.grid_view),
    _ComponentTab(id: 'stats', label: 'Estadísticas', icon: Icons.trending_up),
    _ComponentTab(id: 'charts', label: 'Gráficos', icon: Icons.bar_chart),
    _ComponentTab(id: 'users', label: 'Usuarios', icon: Icons.person_outline),
    _ComponentTab(id: 'alerts', label: 'Alertas', icon: Icons.notifications_none),
    _ComponentTab(id: 'badges', label: 'Badges', icon: Icons.label_outline),
    _ComponentTab(id: 'features', label: 'Características', icon: Icons.lightbulb_outline),
    _ComponentTab(id: 'avatars', label: 'Avatares', icon: Icons.account_circle_outlined),
    _ComponentTab(id: 'buttons', label: 'Botones', icon: Icons.touch_app),
    _ComponentTab(id: 'progress', label: 'Progreso', icon: Icons.speed),
    _ComponentTab(id: 'ratings', label: 'Calificaciones', icon: Icons.star_outline),
    _ComponentTab(id: 'inputs', label: 'Entradas', icon: Icons.input),
    _ComponentTab(id: 'tables', label: 'Tablas', icon: Icons.table_chart_outlined),
    _ComponentTab(id: 'pagination', label: 'Paginación', icon: Icons.navigate_next),
    _ComponentTab(id: 'stat-badges', label: 'Stat Badges', icon: Icons.analytics_outlined),
  ];

  bool _show(String id) => _selectedTab == 'all' || _selectedTab == id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            backgroundColor: AppColors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 60),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '📚 HistoryBook',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.gray900,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Librería de componentes Flutter',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.gray500,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: _buildTabBar(),
            ),
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (_show('stats')) _buildStatsSection(),
                if (_show('charts')) _buildChartsSection(),
                if (_show('users')) _buildUsersSection(),
                if (_show('alerts')) _buildAlertsSection(),
                if (_show('badges')) _buildBadgesSection(),
                if (_show('features')) _buildFeaturesSection(),
                if (_show('avatars')) _buildAvatarsSection(),
                if (_show('buttons')) _buildButtonsSection(),
                if (_show('progress')) _buildProgressSection(),
                if (_show('ratings')) _buildRatingsSection(),
                if (_show('inputs')) _buildInputsSection(),
                if (_show('tables')) _buildTablesSection(),
                if (_show('pagination')) _buildPaginationSection(),
                if (_show('stat-badges')) _buildStatBadgesSection(),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      height: 48,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.gray200)),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _tabs.length,
        itemBuilder: (context, index) {
          final tab = _tabs[index];
          final isSelected = _selectedTab == tab.id;
          return GestureDetector(
            onTap: () => setState(() => _selectedTab = tab.id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: isSelected
                    ? null
                    : Border.all(color: AppColors.gray200),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tab.icon,
                    size: 13,
                    color: isSelected ? Colors.white : AppColors.gray500,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    tab.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? Colors.white : AppColors.gray600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ──────────────────────────────────────────────
  // Sections
  // ──────────────────────────────────────────────

  Widget _sectionHeader(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray900)),
          const SizedBox(height: 4),
          Text(description,
              style: const TextStyle(fontSize: 12, color: AppColors.gray500)),
        ],
      ),
    );
  }

  Widget _section(String title, String description, Widget child) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(title, description),
          child,
        ],
      ),
    );
  }

  // STATS
  Widget _buildStatsSection() {
    final variants = [
      {'title': 'Ventas Totales', 'value': r'$45,231', 'change': 20.1, 'positive': true, 'icon': Icons.shopping_cart_outlined, 'variant': StatsCardVariant.primary},
      {'title': 'Suscripciones', 'value': '+2,350', 'change': 180.1, 'positive': true, 'icon': Icons.person_add_outlined, 'variant': StatsCardVariant.success},
      {'title': 'Pedidos Activos', 'value': '+12,234', 'change': -19.0, 'positive': false, 'icon': Icons.receipt_long_outlined, 'variant': StatsCardVariant.warning},
      {'title': 'Ingresos', 'value': r'$573,024', 'change': 201.0, 'positive': true, 'icon': Icons.trending_up, 'variant': StatsCardVariant.danger},
    ];

    return _section(
      '📊 Tarjetas Estadísticas',
      'Métricas clave con indicadores de tendencia. Usa en dashboards ejecutivos para KPIs.',
      _grid(variants.map((v) => StatsCard(
            title: v['title'] as String,
            value: v['value'] as String,
            changePercent: v['change'] as double,
            isPositive: v['positive'] as bool,
            icon: v['icon'] as IconData,
            variant: v['variant'] as StatsCardVariant,
          )).toList()),
    );
  }

  // CHARTS
  Widget _buildChartsSection() {
    return _section(
      '📈 Gráficos',
      'Visualización de datos con múltiples tipos. Usa fl_chart para gráficas interactivas.',
      _grid([
        ChartCard(
          title: 'Ventas Mensuales',
          subtitle: 'Ene – Jun 2025',
          chartType: ChartType.line,
          data: const [42, 58, 35, 70, 55, 80],
          labels: const ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun'],
          color: AppColors.primary,
        ),
        ChartCard(
          title: 'Pedidos por Día',
          subtitle: 'Última semana',
          chartType: ChartType.bar,
          data: const [20, 35, 28, 45, 30, 55, 40],
          labels: const ['L', 'M', 'X', 'J', 'V', 'S', 'D'],
          color: AppColors.info,
        ),
        ChartCard(
          title: 'Distribución',
          subtitle: 'Por categoría',
          chartType: ChartType.pie,
          data: const [30, 25, 20, 15, 10],
          labels: const ['A', 'B', 'C', 'D', 'E'],
        ),
      ], crossAxisCount: 1),
    );
  }

  // USERS
  Widget _buildUsersSection() {
    return _section(
      '👤 Tarjetas de Usuario',
      'Perfiles de usuario con estado, acciones y métricas sociales.',
      _grid([
        const UserCard(
          name: 'Sofia Avila',
          role: 'UX Designer',
          email: 'sofia@example.com',
          location: 'Madrid, España',
          initials: 'SA',
          avatarColor: AppColors.primary,
          status: 'active',
          followers: 1200,
          following: 340,
          posts: 87,
        ),
        const UserCard(
          name: 'Marco Torres',
          role: 'Full Stack Dev',
          email: 'marco@example.com',
          initials: 'MT',
          avatarColor: Color(0xFF059669),
          status: 'away',
        ),
        const UserCard(
          name: 'Laura Vega',
          role: 'Product Manager',
          initials: 'LV',
          avatarColor: Color(0xFFd97706),
          status: 'inactive',
        ),
      ], oneColumnRatio: 0.82, twoColumnRatio: 0.72),
    );
  }

  // ALERTS
  Widget _buildAlertsSection() {
    return _section(
      '🔔 Alertas',
      'Mensajes de sistema con distintas severidades. Usa para feedback inmediato al usuario.',
      Column(
        children: [
          AlertBanner(
            title: 'Operación exitosa',
            message: 'Los cambios se guardaron correctamente.',
            severity: AlertSeverity.success,
            actionLabel: 'Ver detalles',
            onAction: () {},
          ),
          const SizedBox(height: 10),
          const AlertBanner(
            title: 'Atención requerida',
            message: 'Tu suscripción expira en 3 días. Renueva para mantener el acceso.',
            severity: AlertSeverity.warning,
          ),
          const SizedBox(height: 10),
          const AlertBanner(
            title: 'Error crítico',
            message: 'No se pudo conectar al servidor. Inténtalo de nuevo.',
            severity: AlertSeverity.danger,
          ),
          const SizedBox(height: 10),
          const AlertBanner(
            title: 'Información',
            message: 'Nueva versión disponible. Actualiza para obtener las últimas mejoras.',
            severity: AlertSeverity.info,
          ),
        ],
      ),
    );
  }

  // BADGES
  Widget _buildBadgesSection() {
    return _section(
      '🏷️ Badges',
      'Etiquetas de estado para clasificar elementos. Usa variantes de color con significado semántico.',
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              BadgeWidget(label: 'Primary', variant: BadgeVariant.primary),
              BadgeWidget(label: 'Success', variant: BadgeVariant.success),
              BadgeWidget(label: 'Warning', variant: BadgeVariant.warning),
              BadgeWidget(label: 'Danger', variant: BadgeVariant.danger),
              BadgeWidget(label: 'Info', variant: BadgeVariant.info),
              BadgeWidget(label: 'Neutral', variant: BadgeVariant.neutral),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              BadgeWidget(label: 'Con punto', variant: BadgeVariant.success, dot: true),
              BadgeWidget(label: 'Con ícono', variant: BadgeVariant.info, icon: Icons.star_rounded),
              BadgeWidget(label: 'Pequeño', variant: BadgeVariant.primary, size: BadgeSize.small),
              BadgeWidget(label: 'Grande', variant: BadgeVariant.warning, size: BadgeSize.large),
            ],
          ),
        ],
      ),
    );
  }

  // FEATURES
  Widget _buildFeaturesSection() {
    return _section(
      '✨ Tarjetas de Características',
      'Presenta beneficios y funcionalidades. Ideal para landing pages y secciones de servicios.',
      _grid([
        FeatureCard(
          icon: Icons.bolt,
          iconColor: AppColors.warning,
          title: 'Rendimiento',
          description: 'Componentes optimizados con renderizado eficiente y tamaño mínimo.',
          meta: const [
            FeatureCardMeta(icon: Icons.speed, label: '< 100ms'),
            FeatureCardMeta(icon: Icons.storage, label: '50KB gzip'),
          ],
        ),
        FeatureCard(
          icon: Icons.shield_outlined,
          iconColor: AppColors.primary,
          title: 'Seguro por defecto',
          description: 'Buenas prácticas de seguridad integradas en cada componente.',
          meta: const [
            FeatureCardMeta(icon: Icons.lock_outline, label: 'Validación'),
            FeatureCardMeta(icon: Icons.verified_user_outlined, label: 'HTTPS'),
          ],
        ),
        FeatureCard(
          icon: Icons.palette_outlined,
          iconColor: AppColors.success,
          title: 'Personalizable',
          description: 'Sistema de temas completo para adaptar los componentes a tu marca.',
          meta: const [
            FeatureCardMeta(icon: Icons.design_services, label: 'Temas'),
            FeatureCardMeta(icon: Icons.code, label: 'API limpia'),
          ],
        ),
        FeatureCard(
          icon: Icons.devices_outlined,
          iconColor: AppColors.info,
          title: 'Responsivo',
          description: 'Diseño adaptable que funciona perfectamente en cualquier pantalla.',
          meta: const [
            FeatureCardMeta(icon: Icons.phone_android, label: 'Móvil'),
            FeatureCardMeta(icon: Icons.desktop_windows, label: 'Desktop'),
          ],
        ),
      ]),
    );
  }

  // AVATARS
  Widget _buildAvatarsSection() {
    return _section(
      '👥 Avatares',
      'Representación visual de usuarios. Soporta iniciales, íconos e imágenes.',
      Wrap(
        spacing: 16,
        runSpacing: 16,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: const [
          AvatarWidget(initials: 'SA', size: AvatarSize.xs, backgroundColor: AppColors.primary),
          AvatarWidget(initials: 'MT', size: AvatarSize.small, backgroundColor: Color(0xFF059669)),
          AvatarWidget(initials: 'LV', size: AvatarSize.medium, backgroundColor: Color(0xFFd97706)),
          AvatarWidget(initials: 'JD', size: AvatarSize.large, backgroundColor: Color(0xFFdc2626)),
          AvatarWidget(initials: 'AR', size: AvatarSize.xl, backgroundColor: AppColors.info),
          AvatarWidget(style: AvatarStyle.icon, icon: Icons.person, size: AvatarSize.large, backgroundColor: AppColors.gray500),
          AvatarWidget(initials: 'BF', size: AvatarSize.large, backgroundColor: Color(0xFF7c3aed), showBorder: true),
          AvatarWidget(initials: 'CG', size: AvatarSize.large, backgroundColor: AppColors.primary, statusColor: AppColors.success),
        ],
      ),
    );
  }

  // BUTTONS
  Widget _buildButtonsSection() {
    return _section(
      '🔘 Botones',
      'Elementos interactivos primarios. Proporciona múltiples variantes para jerarquía visual.',
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Variants
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppButton(label: 'Primary', variant: AppButtonVariant.primary, onPressed: () {}),
              AppButton(label: 'Secondary', variant: AppButtonVariant.secondary, onPressed: () {}),
              AppButton(label: 'Success', variant: AppButtonVariant.success, onPressed: () {}),
              AppButton(label: 'Warning', variant: AppButtonVariant.warning, onPressed: () {}),
              AppButton(label: 'Danger', variant: AppButtonVariant.danger, onPressed: () {}),
              AppButton(label: 'Outline', variant: AppButtonVariant.outline, onPressed: () {}),
              AppButton(label: 'Ghost', variant: AppButtonVariant.ghost, onPressed: () {}),
            ],
          ),
          const SizedBox(height: 12),
          // Sizes
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              AppButton(label: 'Small', size: AppButtonSize.small, onPressed: () {}),
              AppButton(label: 'Medium', size: AppButtonSize.medium, onPressed: () {}),
              AppButton(label: 'Large', size: AppButtonSize.large, onPressed: () {}),
            ],
          ),
          const SizedBox(height: 12),
          // With icons
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppButton(label: 'Guardar', icon: Icons.save_outlined, onPressed: () {}),
              AppButton(label: 'Eliminar', variant: AppButtonVariant.danger, icon: Icons.delete_outline, onPressed: () {}),
              AppButton(label: 'Siguiente', icon: Icons.arrow_forward, iconTrailing: true, variant: AppButtonVariant.outline, onPressed: () {}),
              const AppButton(label: 'Cargando', isLoading: true),
              const AppButton(label: 'Desactivado', disabled: true),
            ],
          ),
        ],
      ),
    );
  }

  // PROGRESS
  Widget _buildProgressSection() {
    return _section(
      '📊 Barras de Progreso',
      'Visualiza el progreso de procesos. Usa para descargas, cargas o pasos completados.',
      Column(
        children: const [
          ProgressBar(percentage: 75, variant: ProgressVariant.primary, label: 'Rendimiento', height: 10),
          SizedBox(height: 12),
          ProgressBar(percentage: 90, variant: ProgressVariant.success, label: 'Completado', height: 8),
          SizedBox(height: 12),
          ProgressBar(percentage: 55, variant: ProgressVariant.warning, label: 'En progreso', height: 12),
          SizedBox(height: 12),
          ProgressBar(percentage: 25, variant: ProgressVariant.danger, label: 'Crítico', height: 10),
          SizedBox(height: 12),
          ProgressBar(percentage: 60, variant: ProgressVariant.info, label: 'Procesando', height: 6),
        ],
      ),
    );
  }

  // RATINGS
  Widget _buildRatingsSection() {
    return _section(
      '⭐ Calificaciones',
      'Sistema de estrellas para valoraciones. Soporta modo solo lectura e interactivo.',
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RatingWidget(value: 4.5, totalReviews: 128),
          const SizedBox(height: 10),
          const RatingWidget(value: 3.0, totalReviews: 56, size: 24),
          const SizedBox(height: 10),
          const RatingWidget(value: 5.0, totalReviews: 300, activeColor: AppColors.primary),
          const SizedBox(height: 10),
          RatingWidget(
            value: 2.0,
            interactive: true,
            size: 28,
            onChanged: (v) {},
          ),
        ],
      ),
    );
  }

  // INPUTS
  Widget _buildInputsSection() {
    return _section(
      '📝 Campos de Entrada',
      'Inputs con validación, íconos y tipos especializados. Adapta el tipo al dato esperado.',
      Column(
        children: const [
          InputFieldWidget(
            label: 'Buscar',
            type: InputFieldType.search,
            placeholder: 'Buscar componentes...',
          ),
          SizedBox(height: 12),
          InputFieldWidget(
            label: 'Email',
            type: InputFieldType.email,
            placeholder: 'usuario@ejemplo.com',
            prefixIcon: Icons.email_outlined,
          ),
          SizedBox(height: 12),
          InputFieldWidget(
            label: 'Contraseña',
            type: InputFieldType.password,
            placeholder: 'Introduce tu contraseña',
            prefixIcon: Icons.lock_outline,
          ),
          SizedBox(height: 12),
          InputFieldWidget(
            label: 'Con error',
            placeholder: 'Campo requerido',
            errorText: 'Este campo es obligatorio',
            prefixIcon: Icons.warning_amber_outlined,
          ),
          SizedBox(height: 12),
          InputFieldWidget(
            label: 'Comentarios',
            type: InputFieldType.textarea,
            placeholder: 'Escribe tu comentario...',
            rows: 4,
          ),
        ],
      ),
    );
  }

  // TABLES
  Widget _buildTablesSection() {
    return _section(
      '📋 Tabla de Datos',
      'Tabla ordenable y responsiva. Ideal para presentar datos estructurados.',
      DataTableWidget(
        columns: const [
          TableColumn(id: 'name', label: 'NOMBRE'),
          TableColumn(id: 'role', label: 'ROL'),
          TableColumn(id: 'status', label: 'ESTADO'),
          TableColumn(id: 'date', label: 'FECHA'),
        ],
        rows: const [
          {'name': 'Alba Sánchez', 'role': 'Designer', 'status': 'Active', 'date': '2025-01-15'},
          {'name': 'Bruno López', 'role': 'Developer', 'status': 'Active', 'date': '2025-02-10'},
          {'name': 'Carla Ruiz', 'role': 'Manager', 'status': 'Away', 'date': '2024-11-20'},
          {'name': 'David García', 'role': 'Analyst', 'status': 'Inactive', 'date': '2024-09-08'},
          {'name': 'Elena Pons', 'role': 'Developer', 'status': 'Active', 'date': '2025-03-01'},
        ],
      ),
    );
  }

  // PAGINATION
  Widget _buildPaginationSection() {
    return _section(
      '⏭️ Paginación',
      'Controles de navegación entre páginas. Muestra total de páginas e índice actual.',
      Column(
        children: [
          PaginationWidget(
            currentPage: _currentPage,
            totalPages: 8,
            onPageChanged: (p) => setState(() => _currentPage = p),
          ),
          const SizedBox(height: 12),
          PaginationWidget(
            currentPage: _currentPage,
            totalPages: 8,
            showPageNumbers: false,
            onPageChanged: (p) => setState(() => _currentPage = p),
          ),
          const SizedBox(height: 8),
          Text(
            'Página actual: $_currentPage',
            style: const TextStyle(fontSize: 13, color: AppColors.gray500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // STAT BADGES
  Widget _buildStatBadgesSection() {
    return _section(
      '🎯 Badges Estadísticos',
      'Mini tarjetas con números y contexto. Perfectas para dashboards compactos.',
      _grid([
        const StatBadge(
          label: 'Usuarios activos',
          number: '8,542',
          icon: Icons.people_alt_outlined,
          variant: StatBadgeVariant.primary,
          trend: '12%',
          trendPositive: true,
        ),
        const StatBadge(
          label: 'Ingresos',
          number: r'$24,750',
          icon: Icons.attach_money,
          variant: StatBadgeVariant.success,
          trend: '8.3%',
          trendPositive: true,
        ),
        const StatBadge(
          label: 'Tareas pendientes',
          number: '143',
          icon: Icons.radar_outlined,
          variant: StatBadgeVariant.warning,
          trend: '5%',
          trendPositive: false,
        ),
        const StatBadge(
          label: 'Errores',
          number: '23',
          icon: Icons.bug_report_outlined,
          variant: StatBadgeVariant.danger,
          trend: '2.1%',
          trendPositive: false,
        ),
      ]),
    );
  }

  // ──────────────────────────────────────────────
  // Helpers
  // ──────────────────────────────────────────────

  Widget _grid(
    List<Widget> children, {
    int crossAxisCount = 2,
    double? oneColumnRatio,
    double? twoColumnRatio,
  }) {
    return LayoutBuilder(builder: (context, c) {
      final int cols;
      if (crossAxisCount > 1 && c.maxWidth < 560) {
        cols = 1;
      } else if (c.maxWidth > 700) {
        cols = crossAxisCount.clamp(2, 4);
      } else {
        cols = crossAxisCount.clamp(1, 2);
      }

      final double ratio;
      if (cols == 1) {
        ratio = oneColumnRatio ?? (crossAxisCount == 1 ? 1.45 : 1.20);
      } else if (cols == 2) {
        ratio = twoColumnRatio ?? (crossAxisCount == 1 ? 1.50 : 1.02);
      } else {
        ratio = crossAxisCount == 1 ? 1.60 : 1.0;
      }

      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: cols,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: ratio,
        children: children,
      );
    });
  }
}
