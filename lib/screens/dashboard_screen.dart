import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';

import '../providers/mood_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const moodLabels = {
    '😊': 'Muy bien',
    '🙂': 'Bien',
    '😐': 'Más o menos',
    '😞': 'Mal',
    '😭': 'Muy mal',
    '🤷': 'No sé',
  };

  static const moodScores = {
    '😊': 5,
    '🙂': 4,
    '😐': 3,
    '😞': 2,
    '😭': 1,
    '🤷': 2,
  };

  static const moodColors = {
    '😊': Color(0xFF7CB342),
    '🙂': Color(0xFF42A5F5),
    '😐': Color(0xFFFFB300),
    '😞': Color(0xFFFB8C00),
    '😭': Color(0xFFEF5350),
    '🤷': Color(0xFF8E24AA),
  };

  Color _colorForMood(String emoji) {
    return moodColors[emoji] ?? Colors.purple;
  }

  double _scoreForMood(String emoji) {
    return moodScores[emoji]?.toDouble() ?? 1.0;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MoodProvider>(context);
    final moods = provider.moods;

    final moodCount = {for (var key in moodLabels.keys) key: 0};
    for (final moodEntry in moods) {
      final rawMood = moodEntry.mood;
      final emoji = rawMood.split(' ').first;
      if (moodCount.containsKey(emoji)) {
        moodCount[emoji] = moodCount[emoji]! + 1;
      }
    }

    final totalRecords = moods.length;
    final averageScore = totalRecords > 0
        ? moods
            .map((entry) => _scoreForMood(entry.mood.split(' ').first))
            .reduce((value, element) => value + element) /
            totalRecords
        : 0.0;

    final lineSpots = moods.asMap().entries.map((entry) {
      final moodEmoji = entry.value.mood.split(' ').first;
      return FlSpot(entry.key.toDouble() + 1, _scoreForMood(moodEmoji));
    }).toList();

    final maxMoodCount = moodCount.values.fold<int>(0, (prev, value) => value > prev ? value : prev);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard emocional'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),
          const Text(
            'Resumen emocional',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Visualiza tus estados de ánimo con gráficos y tendencias para entender tu día a día.',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatItem('Registros', '$totalRecords', context),
                  _buildStatItem('Promedio', averageScore > 0 ? averageScore.toStringAsFixed(1) : '-', context),
                  _buildStatItem('Emociones', '${moodCount.values.where((value) => value > 0).length}', context),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            clipBehavior: Clip.hardEdge,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  color: Theme.of(context).colorScheme.primary.withAlpha((0.08 * 255).round()),
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    'Distribución de estados',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                AspectRatio(
                  aspectRatio: 1.1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                    child: moodCount.values.every((count) => count == 0)
                        ? Center(
                            child: Text(
                              'Aún no hay emociones registradas',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                            ),
                          )
                        : PieChart(
                            PieChartData(
                              sections: moodCount.entries
                                  .where((entry) => entry.value > 0)
                                  .map((entry) {
                                    return PieChartSectionData(
                                      value: entry.value.toDouble(),
                                      title: '${entry.key} ${entry.value}',
                                      color: _colorForMood(entry.key),
                                      radius: 70,
                                      titleStyle: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      showTitle: true,
                                    );
                                  })
                                  .toList(),
                              centerSpaceRadius: 40,
                              sectionsSpace: 6,
                              borderData: FlBorderData(show: false),
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Comparación por frecuencia',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 260,
                    child: BarChart(
                      BarChartData(
                        maxY: maxMoodCount.toDouble() + 1,
                        minY: 0,
                        barGroups: moodCount.entries.map((entry) {
                          final index = moodCount.keys.toList().indexOf(entry.key);
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: entry.value.toDouble(),
                                color: _colorForMood(entry.key),
                                width: 20,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ],
                          );
                        }).toList(),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              getTitlesWidget: (value, meta) {
                                final index = value.toInt();
                                if (index < 0 || index >= moodCount.length) return const SizedBox();
                                final emoji = moodCount.keys.elementAt(index);
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  child: Text(emoji, style: const TextStyle(fontSize: 16)),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              reservedSize: 30,
                              getTitlesWidget: (value, meta) {
                                return Text(value.toInt().toString(), style: const TextStyle(fontSize: 11));
                              },
                            ),
                          ),
                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: FlGridData(show: true, horizontalInterval: 1, drawVerticalLine: false),
                        borderData: FlBorderData(show: false),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Tendencia emocional',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 260,
                    child: lineSpots.isEmpty
                        ? Center(
                            child: Text(
                              'Registra tu ánimo para ver la tendencia.',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                            ),
                          )
                        : LineChart(
                            LineChartData(
                              minY: 1,
                              maxY: 5,
                              lineBarsData: [
                                LineChartBarData(
                                  spots: lineSpots,
                                  isCurved: true,
                                  color: Theme.of(context).colorScheme.primary,
                                  barWidth: 4,
                                  dotData: FlDotData(show: true),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: Theme.of(context).colorScheme.primary.withAlpha((0.2 * 255).round()),
                                  ),
                                ),
                              ],
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 32,
                                    getTitlesWidget: (value, meta) {
                                      if (value % 1 != 0) return const SizedBox.shrink();
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,
                                        child: Text(value.toInt().toString(), style: const TextStyle(fontSize: 11)),
                                      );
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    reservedSize: 50,
                                    getTitlesWidget: (value, meta) {
                                      final labels = {1: 'Baja', 3: 'Media', 5: 'Alta'};
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,
                                        child: Text(labels[value.toInt()] ?? '', style: const TextStyle(fontSize: 10)),
                                      );
                                    },
                                  ),
                                ),
                                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              ),
                              gridData: FlGridData(show: true, horizontalInterval: 1, drawVerticalLine: false),
                              borderData: FlBorderData(show: false),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            runSpacing: 12,
            spacing: 12,
            children: moodCount.entries.map((entry) {
              return Container(
                width: MediaQuery.of(context).size.width / 2 - 26,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _colorForMood(entry.key).withAlpha((0.12 * 255).round()),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${entry.key} ${moodLabels[entry.key] ?? ''}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${entry.value} registros',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
          ),
        ],
      ),
    );
  }
}
