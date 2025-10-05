import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'themes_screen.dart';
import 'stats_screen.dart';

class PhasesScreen extends StatefulWidget {
  @override
  _PhasesScreenState createState() => _PhasesScreenState();
}

class _PhasesScreenState extends State<PhasesScreen> {
  List<dynamic> phases = [];
  Map<String, dynamic> stats = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final api = Provider.of<UserProvider>(context, listen: false).api;
    final phaseData = await api.getPhases();
    final statsData = await api.getStats();
    setState(() {
      phases = phaseData;
      stats = statsData;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Phases'),
        actions: [
          IconButton(
            icon: Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => StatsScreen()),
              );
            },
          ),
        ],
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16),
              children: phases.map((phase) {
                int points = (stats['by_phase'] ?? []).firstWhere(
                  (s) => s['phase_id'] == phase['id'],
                  orElse: () => {'total_points': 0},
                )['total_points'];
                return Card(
                  child: ListTile(
                    title: Text(phase['title']),
                    subtitle: Text('Points: $points'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ThemesScreen(phase: phase),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
    );
  }
}
