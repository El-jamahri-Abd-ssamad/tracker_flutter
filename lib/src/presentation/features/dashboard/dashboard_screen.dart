import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../vehicles/vehicle_controller.dart';
import 'dashboard_controller.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: Text('OVERVIEW', style: GoogleFonts.montserrat(letterSpacing: 2, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.garage_outlined, color: Color(0xFF2D5A27)),
            onPressed: () => context.push('/vehicles'),
          ),
        ],
      ),
      body: statsAsync.when(
        data: (stats) => RefreshIndicator(
          color: const Color(0xFF2D5A27),
          onRefresh: () async => ref.refresh(dashboardControllerProvider),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryCards(stats),
                const SizedBox(height: 32),
                _buildSectionHeader('EXPENSE DISTRIBUTION'),
                const SizedBox(height: 16),
                _buildExpenseDistribution(stats),
                const SizedBox(height: 32),
                _buildSectionHeader('FUEL CONSUMPTION TREND'),
                const SizedBox(height: 16),
                _buildFuelTrend(stats),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSectionHeader('RECENT ACTIVITIES'),
                    TextButton(
                      onPressed: () {},
                      child: Text('VIEW ALL', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF8B9D83))),
                    ),
                  ],
                ),
                _buildRecentMaintenance(stats),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF2D5A27))),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddOptions(context),
        backgroundColor: const Color(0xFF2D5A27),
        foregroundColor: Colors.white,
        elevation: 4,
        label: Text('NEW ENTRY', style: GoogleFonts.inter(fontWeight: FontWeight.bold, letterSpacing: 1)),
        icon: const Icon(Icons.add_rounded),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.montserrat(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.5,
        color: const Color(0xFF2D5A27).withOpacity(0.6),
      ),
    );
  }

  Widget _buildSummaryCards(DashboardStats stats) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'MONTHLY SPEND',
            value: '${stats.totalExpensesMonth.toInt()} DH',
            color: const Color(0xFF2D5A27),
            icon: Icons.account_balance_wallet_outlined,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'FUEL VOLUME',
            value: '${stats.fuelLitersPerMonth.values.fold(0.0, (a, b) => a + b).toInt()} L',
            color: const Color(0xFF8B9D83),
            icon: Icons.local_gas_station_outlined,
          ),
        ),
      ],
    );
  }

  Widget _buildExpenseDistribution(DashboardStats stats) {
    if (stats.totalExpensesMonth == 0) {
      return Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Center(child: Text('No data recorded yet', style: GoogleFonts.inter(color: Colors.grey))),
      );
    }
    return Container(
      height: 220,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: PieChart(
        PieChartData(
          sectionsSpace: 4,
          centerSpaceRadius: 40,
          sections: [
            PieChartSectionData(
              value: stats.fuelExpensesMonth,
              title: 'Fuel',
              titleStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
              color: const Color(0xFF2D5A27),
              radius: 60,
            ),
            PieChartSectionData(
              value: stats.maintenanceExpensesMonth,
              title: 'Maint.',
              titleStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
              color: const Color(0xFF8B9D83),
              radius: 60,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFuelTrend(DashboardStats stats) {
    if (stats.fuelAmountPerMonth.isEmpty) {
      return Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Center(child: Text('Add fuel entries to see trends', style: GoogleFonts.inter(color: Colors.grey))),
      );
    }
    final entries = stats.fuelAmountPerMonth.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    
    return Container(
      height: 220,
      padding: const EdgeInsets.only(top: 32, right: 24, left: 8, bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: LineChart(
        LineChartData(
          lineBarsData: [
            LineChartBarData(
              spots: entries.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.value)).toList(),
              isCurved: true,
              color: const Color(0xFF2D5A27),
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                  radius: 6,
                  color: Colors.white,
                  strokeWidth: 3,
                  strokeColor: const Color(0xFF2D5A27),
                ),
              ),
              belowBarData: BarAreaData(
                show: true,
                color: const Color(0xFF2D5A27).withOpacity(0.1),
              ),
            ),
          ],
          titlesData: const FlTitlesData(show: false),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  Widget _buildRecentMaintenance(DashboardStats stats) {
    if (stats.recentMaintenance.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Center(child: Text('No maintenance recorded', style: GoogleFonts.inter(color: Colors.grey))),
      );
    }
    return Column(
      children: stats.recentMaintenance.map((m) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF5F5DC), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.build_outlined, color: Color(0xFF2D5A27), size: 20),
          ),
          title: Text(m.description, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text(DateFormat('MMM dd, yyyy').format(m.date), style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
          trailing: Text('${m.amount.toInt()} DH', style: GoogleFonts.inter(fontWeight: FontWeight.w800, color: const Color(0xFF2D5A27))),
        ),
      )).toList(),
    );
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.local_gas_station),
            title: const Text('Add Fuel'),
            onTap: () {
              context.pop();
              context.push('/fuel/add');
            },
          ),
          ListTile(
            leading: const Icon(Icons.build),
            title: const Text('Add Maintenance'),
            onTap: () {
              context.pop();
              context.push('/maintenance/add');
            },
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({required this.title, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              top: -10,
              child: Icon(icon, color: color.withOpacity(0.05), size: 80),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 20),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      color: Colors.grey.shade500,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF2D5A27),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
