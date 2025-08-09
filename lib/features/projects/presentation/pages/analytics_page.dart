import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sempiterno_test/shared/standard_app_bar.dart';
import '../cubit/projects_cubit.dart';

class AnalyticsPage extends StatefulWidget {
  final String userId;

  const AnalyticsPage({super.key, required this.userId});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  Map<String, dynamic>? userStats;

  @override
  void initState() {
    super.initState();
    _loadUserStats();
  }

  Future<void> _loadUserStats() async {
    try {
      final stats = await context.read<ProjectsCubit>().getUserStats(
        widget.userId,
      );
      setState(() {
        userStats = stats;
      });
    } catch (e) {
      // Manejar error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: StandardAppBar(title: 'Estadísticas'),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.white],
          ),
        ),
        child: SafeArea(
          child:
              userStats == null
                  ? const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                  : _buildAnalyticsContent(),
        ),
      ),
    );
  }

  Widget _buildAnalyticsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _buildHeader(),
          const SizedBox(height: 24),

          // Proyectos Overview
          _buildProjectsOverview(),
          const SizedBox(height: 24),

          // Tareas Overview
          _buildTasksOverview(),
          const SizedBox(height: 24),

          // Gráficos de Progreso
          _buildProgressCharts(),
          const SizedBox(height: 24),

          // Estadísticas Detalladas
          _buildDetailedStats(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(Icons.analytics, size: 48, color: Colors.blue),
          const SizedBox(height: 16),
          const Text(
            'Resumen General',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Estadísticas de tus proyectos y tareas',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProjectsOverview() {
    final totalProjects = userStats!['totalProjects'] ?? 0;
    final activeProjects = userStats!['activeProjects'] ?? 0;
    final completedProjects = userStats!['completedProjects'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.folder, color: Colors.blue, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Proyectos',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total',
                  totalProjects.toString(),
                  Icons.folder,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Activos',
                  activeProjects.toString(),
                  Icons.play_arrow,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Completados',
                  completedProjects.toString(),
                  Icons.check_circle,
                  Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTasksOverview() {
    final totalTasks = userStats!['totalTasks'] ?? 0;
    final completedTasks = userStats!['completedTasks'] ?? 0;
    final pendingTasks = totalTasks - completedTasks;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.task, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Tareas',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total',
                  totalTasks.toString(),
                  Icons.task,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Completadas',
                  completedTasks.toString(),
                  Icons.check_circle,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Pendientes',
                  pendingTasks.toString(),
                  Icons.schedule,
                  Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCharts() {
    final totalTasks = userStats!['totalTasks'] ?? 0;
    final completedTasks = userStats!['completedTasks'] ?? 0;
    final totalProjects = userStats!['totalProjects'] ?? 0;
    final completedProjects = userStats!['completedProjects'] ?? 0;

    final taskProgress = totalTasks > 0 ? completedTasks / totalTasks : 0.0;
    final projectProgress =
        totalProjects > 0 ? completedProjects / totalProjects : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.trending_up, color: Colors.purple, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Progreso General',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildProgressItem(
            'Progreso de Tareas',
            taskProgress,
            '${(taskProgress * 100).toInt()}%',
            Colors.green,
          ),
          const SizedBox(height: 16),
          _buildProgressItem(
            'Progreso de Proyectos',
            projectProgress,
            '${(projectProgress * 100).toInt()}%',
            Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.insights, color: Colors.indigo, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Estadísticas Detalladas',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildDetailItem(
            'Promedio de tareas por proyecto',
            _calculateAverageTasksPerProject(),
            Icons.analytics,
            Colors.indigo,
          ),
          const SizedBox(height: 12),
          _buildDetailItem(
            'Tasa de completación',
            '${_calculateCompletionRate()}%',
            Icons.trending_up,
            Colors.green,
          ),
          const SizedBox(height: 12),
          _buildDetailItem(
            'Proyectos más activos',
            _getMostActiveProjects(),
            Icons.star,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem(
    String title,
    double progress,
    String percentage,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            Text(
              percentage,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey.shade200,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildDetailItem(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _calculateAverageTasksPerProject() {
    final totalTasks = userStats!['totalTasks'] ?? 0;
    final totalProjects = userStats!['totalProjects'] ?? 0;

    if (totalProjects == 0) return '0';
    return (totalTasks / totalProjects).toStringAsFixed(1);
  }

  String _calculateCompletionRate() {
    final totalTasks = userStats!['totalTasks'] ?? 0;
    final completedTasks = userStats!['completedTasks'] ?? 0;

    if (totalTasks == 0) return '0';
    return ((completedTasks / totalTasks) * 100).toInt().toString();
  }

  String _getMostActiveProjects() {
    final activeProjects = userStats!['activeProjects'] ?? 0;
    final totalProjects = userStats!['totalProjects'] ?? 0;

    if (totalProjects == 0) return '0';
    return activeProjects.toString();
  }
}
