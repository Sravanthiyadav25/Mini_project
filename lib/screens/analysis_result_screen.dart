import 'package:flutter/material.dart';
import '../models/models.dart';

class AnalysisResultScreen extends StatelessWidget {
  final AnalysisResult analysisResult;
  final VoidCallback onBackPressed;

  const AnalysisResultScreen({
    super.key,
    required this.analysisResult,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analysis Results'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.indigo[700],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: onBackPressed,
        ),
      ),
      body: Container(
        color: Colors.grey[50],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main title
              const Text(
                'Daily Insight',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Analysis completed at ${_formatTime(analysisResult.analysisDate)}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),

              // Key stats in cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Total',
                      value: analysisResult.totalNotifications.toString(),
                      icon: Icons.notifications,
                      color: const Color(0xFF2196F3),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Important',
                      value: analysisResult.importantCount.toString(),
                      icon: Icons.star,
                      color: const Color(0xFFFFEB3B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Normal',
                      value: analysisResult.normalCount.toString(),
                      icon: Icons.schedule,
                      color: const Color(0xFF4CAF50),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Ignored',
                      value: analysisResult.ignoredCount.toString(),
                      icon: Icons.close,
                      color: const Color(0xFFF44336),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Summary message
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📊 Summary',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You received ${analysisResult.totalNotifications} notifications today. '
                      'Only ${analysisResult.importantCount} were important. '
                      'You wasted time on ${analysisResult.ignoredCount} less important notifications.',
                      style: const TextStyle(fontSize: 14, height: 1.6),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '✨ ${analysisResult.importancePercentage.toStringAsFixed(1)}% of your notifications '
                      'actually need your attention.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Category breakdown
              const Text(
                'Category Breakdown',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ..._buildCategoryBreakdown(),
              const SizedBox(height: 28),

              // Recommendations
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💡 Tips to Reduce Notification Overload',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTip('Mute social media notifications'),
                    _buildTip('Enable Do Not Disturb during work hours'),
                    _buildTip('Disable promotional notifications'),
                    _buildTip('Keep only critical app notifications enabled'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: color),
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
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryBreakdown() {
    return analysisResult.categoryBreakdown.entries.map((entry) {
      final categoryConfig = CategoryConfig.fromCategory(entry.key);
      final count = entry.value;
      final percentage = (count / analysisResult.totalNotifications * 100)
          .toStringAsFixed(1);

      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Icon(categoryConfig.icon, color: categoryConfig.color, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        categoryConfig.label,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        '$count ($percentage%)',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: count / analysisResult.totalNotifications,
                      minHeight: 6,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        categoryConfig.color.withOpacity(0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildTip(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Text('✓ ', style: TextStyle(color: Colors.amber, fontSize: 18)),
          Expanded(
            child: Text(tip, style: const TextStyle(fontSize: 13, height: 1.4)),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final meridiem = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $meridiem';
  }
}
