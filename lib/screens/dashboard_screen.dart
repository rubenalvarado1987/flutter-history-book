import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/stats_card.dart';
import '../widgets/chart_card.dart';
import '../widgets/alert_banner.dart';
import '../widgets/stat_badge.dart';
import '../widgets/progress_bar.dart';
import '../widgets/data_table_widget.dart';
import '../widgets/avatar_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.white,
            elevation: 0,
            title: const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.gray900,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_outlined, color: AppColors.gray600),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: AvatarWidget(
                  initials: 'JD',
                  size: AvatarSize.small,
                  backgroundColor: AppColors.primary,
                  statusColor: AppColors.success,
                ),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Welcome banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Buen día, Juan 👋',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Aquí tienes el resumen de hoy',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Ver reportes →',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.bar_chart_rounded, size: 64, color: Colors.white24),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Alert
                const AlertBanner(
                  title: 'Actualización disponible',
                  message: 'Nueva versión 2.1 disponible con mejoras de rendimiento.',
                  severity: AlertSeverity.info,
                  dismissible: true,
                ),
                const SizedBox(height: 16),

                // KPI Grid
                _SectionLabel(label: 'Métricas clave'),
                const SizedBox(height: 12),
                LayoutBuilder(builder: (ctx, c) {
                  final cols = c.maxWidth > 900 ? 4 : (c.maxWidth > 520 ? 2 : 1);
                  final ratio = cols == 1 ? 2.0 : (cols == 2 ? 1.25 : 1.15);
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: cols,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: ratio,
                    children: const [
                      StatsCard(
                        title: 'Ventas',
                        value: r'$45.2K',
                        changePercent: 20.1,
                        isPositive: true,
                        icon: Icons.shopping_cart_outlined,
                        variant: StatsCardVariant.primary,
                      ),
                      StatsCard(
                        title: 'Usuarios',
                        value: '8,542',
                        changePercent: 12.5,
                        isPositive: true,
                        icon: Icons.people_alt_outlined,
                        variant: StatsCardVariant.success,
                      ),
                      StatsCard(
                        title: 'Pedidos',
                        value: '1,234',
                        changePercent: 5.0,
                        isPositive: false,
                        icon: Icons.receipt_long_outlined,
                        variant: StatsCardVariant.warning,
                      ),
                      StatsCard(
                        title: 'Tasa Conv.',
                        value: '3.6%',
                        changePercent: 1.2,
                        isPositive: true,
                        icon: Icons.percent,
                        variant: StatsCardVariant.danger,
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 24),

                // Charts
                _SectionLabel(label: 'Análisis de datos'),
                const SizedBox(height: 12),
                ChartCard(
                  title: 'Ventas 2025',
                  subtitle: 'Evolución mensual',
                  chartType: ChartType.line,
                  data: const [35, 50, 42, 68, 58, 75, 80, 72, 88, 95, 85, 100],
                  labels: const ['E', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'],
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                ChartCard(
                  title: 'Pedidos por día',
                  subtitle: 'Última semana',
                  chartType: ChartType.bar,
                  data: const [20, 35, 28, 45, 30, 55, 40],
                  labels: const ['L', 'M', 'X', 'J', 'V', 'S', 'D'],
                  color: AppColors.info,
                ),
                const SizedBox(height: 24),

                // Progress
                _SectionLabel(label: 'Objetivos del trimestre'),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.gray200),
                  ),
                  child: const Column(
                    children: [
                      ProgressBar(percentage: 78, label: 'Ventas', variant: ProgressVariant.primary),
                      SizedBox(height: 14),
                      ProgressBar(percentage: 92, label: 'Satisfacción', variant: ProgressVariant.success),
                      SizedBox(height: 14),
                      ProgressBar(percentage: 55, label: 'Captación', variant: ProgressVariant.warning),
                      SizedBox(height: 14),
                      ProgressBar(percentage: 30, label: 'Retención', variant: ProgressVariant.danger),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Stat Badges Row
                _SectionLabel(label: 'Resumen rápido'),
                const SizedBox(height: 12),
                LayoutBuilder(builder: (ctx, c) {
                  final cols = c.maxWidth > 900 ? 4 : (c.maxWidth > 520 ? 2 : 1);
                  final ratio = cols == 1 ? 2.35 : 1.80;
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: cols,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: ratio,
                    children: const [
                      StatBadge(
                        label: 'Sesiones',
                        number: '24.5K',
                        icon: Icons.bar_chart,
                        variant: StatBadgeVariant.primary,
                        trend: '14%',
                        trendPositive: true,
                      ),
                      StatBadge(
                        label: 'Nuevos usuarios',
                        number: '1,234',
                        icon: Icons.person_add_outlined,
                        variant: StatBadgeVariant.success,
                        trend: '6%',
                        trendPositive: true,
                      ),
                      StatBadge(
                        label: 'Tickets abiertos',
                        number: '48',
                        icon: Icons.support_agent_outlined,
                        variant: StatBadgeVariant.warning,
                        trend: '3%',
                        trendPositive: false,
                      ),
                      StatBadge(
                        label: 'Churn rate',
                        number: '2.1%',
                        icon: Icons.person_remove_outlined,
                        variant: StatBadgeVariant.danger,
                        trend: '0.5%',
                        trendPositive: false,
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 24),

                // Table
                _SectionLabel(label: 'Últimas transacciones'),
                const SizedBox(height: 12),
                DataTableWidget(
                  columns: const [
                    TableColumn(id: 'name', label: 'CLIENTE'),
                    TableColumn(id: 'amount', label: 'IMPORTE'),
                    TableColumn(id: 'status', label: 'ESTADO'),
                    TableColumn(id: 'date', label: 'FECHA'),
                  ],
                  rows: const [
                    {'name': 'Alba S.', 'amount': r'$1,200', 'status': 'Active', 'date': '03/03/2026'},
                    {'name': 'Bruno L.', 'amount': r'$840', 'status': 'Pending', 'date': '02/03/2026'},
                    {'name': 'Carla R.', 'amount': r'$2,150', 'status': 'Active', 'date': '01/03/2026'},
                    {'name': 'David G.', 'amount': r'$320', 'status': 'Inactive', 'date': '28/02/2026'},
                    {'name': 'Elena P.', 'amount': r'$980', 'status': 'Active', 'date': '27/02/2026'},
                  ],
                ),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.gray800,
      ),
    );
  }
}
