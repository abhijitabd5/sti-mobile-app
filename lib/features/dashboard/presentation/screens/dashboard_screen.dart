import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_drawer.dart';
import '../../../../core/widgets/app_status.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../../../auth/domain/entities/user.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: AppColors.background(context),
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: AppTextStyles.heading.copyWith(fontSize: 20),
        ),
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary(context)),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: AppColors.textPrimary(context),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcome(context, user?.displayName ?? 'Admin'),

            const SizedBox(height: 28),

            // Statistics Grid
            _buildStatsGrid(context),

            const SizedBox(height: 28),

            // Enrollment Trend Graph
            _buildEnrollmentChart(context),

            const SizedBox(height: 28),

            // Quick Actions
            _buildQuickActions(context),

            const SizedBox(height: 28),

            // Recent Activity
            _buildRecentActivity(context),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Welcome Header
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildWelcome(BuildContext context, String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back,',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textLabel(context),
          ),
        ),
        Text(
          name,
          style: AppTextStyles.heading.copyWith(
            color: AppColors.textPrimary(context),
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Stats Grid (2x2)
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildStatsGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.4,
      children: [
        _buildStatCard(
          context,
          'Total Students',
          '1,254',
          Icons.people_rounded,
          AppColors.primary,
          '+12%',
        ),
        _buildStatCard(
          context,
          'Active Courses',
          '24',
          Icons.book_rounded,
          const Color(0xFF10B981),
          '+2',
        ),
        _buildStatCard(
          context,
          'Enquiries',
          '48',
          Icons.mark_email_unread_rounded,
          const Color(0xFFF59E0B),
          '-5%',
        ),
        _buildStatCard(
          context,
          'Revenue',
          '₹4.2L',
          Icons.account_balance_wallet_rounded,
          const Color(0xFF8B5CF6),
          '+18%',
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
    String trend,
  ) {
    final isNegative = trend.startsWith('-');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Text(
                trend,
                style: AppTextStyles.metadata.copyWith(
                  color: isNegative
                      ? const Color(0xFFEF4444)
                      : const Color(0xFF10B981),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.subheading.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary(context),
                ),
              ),
              Text(
                title,
                style: AppTextStyles.metadata.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Enrollment Line Chart
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildEnrollmentChart(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Enrollment Trend', style: AppTextStyles.subheading),
              AppStatusBadge.active(
                ActiveStatus.active,
                size: StatusBadgeSize.small,
              ),
            ],
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.7,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: AppColors.border(context).withOpacity(0.5),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        const days = [
                          'Mon',
                          'Tue',
                          'Wed',
                          'Thu',
                          'Fri',
                          'Sat',
                          'Sun',
                        ];
                        if (value >= 0 && value < 7) {
                          return Text(
                            days[value.toInt()],
                            style: AppTextStyles.metadata.copyWith(
                              fontSize: 10,
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) => Text(
                        value.toInt().toString(),
                        style: AppTextStyles.metadata.copyWith(fontSize: 10),
                      ),
                      reservedSize: 28,
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 100,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 30),
                      FlSpot(1, 45),
                      FlSpot(2, 40),
                      FlSpot(3, 75),
                      FlSpot(4, 50),
                      FlSpot(5, 85),
                      FlSpot(6, 95),
                    ],
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Quick Actions
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Actions', style: AppTextStyles.subheading),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildActionItem(
                context,
                'New Student',
                Icons.person_add_rounded,
                AppColors.primary,
              ),
              _buildActionItem(
                context,
                'Add Course',
                Icons.add_task_rounded,
                const Color(0xFF10B981),
              ),
              _buildActionItem(
                context,
                'Pay Fee',
                Icons.payment_rounded,
                const Color(0xFFF59E0B),
              ),
              _buildActionItem(
                context,
                'Certificate',
                Icons.verified_rounded,
                const Color(0xFF8B5CF6),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionItem(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      width: 100,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.metadata.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary(context),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Recent Activity
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildRecentActivity(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Activities', style: AppTextStyles.subheading),
              Text(
                'View All',
                style: AppTextStyles.metadata.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildActivityItem(
            context,
            'New enrollment: Arjun Kumar',
            'Heavy Equipment Operation',
            '2 mins ago',
            Icons.person_add_rounded,
          ),
          _buildActivityDivider(context),
          _buildActivityItem(
            context,
            'Payment received: ₹15,000',
            'From Student ID: STI-2024-089',
            '1 hour ago',
            Icons.payments_rounded,
          ),
          _buildActivityDivider(context),
          _buildActivityItem(
            context,
            'Certificate Issued',
            'Arun V. (Crane Operator)',
            '3 hours ago',
            Icons.verified_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    String title,
    String subtitle,
    String time,
    IconData icon,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.background(context),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.textLabel(context), size: 18),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.label.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
              Text(
                subtitle,
                style: AppTextStyles.metadata.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),
            ],
          ),
        ),
        Text(time, style: AppTextStyles.metadata.copyWith(fontSize: 10)),
      ],
    );
  }

  Widget _buildActivityDivider(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Divider(height: 1, color: AppColors.border(context)),
    );
  }
}
