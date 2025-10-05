import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class StatsScreen extends StatefulWidget {
  @override
  _StatsScreenState createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  Map<String, dynamic> stats = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchStats();
  }

  Future<void> fetchStats() async {
    final api = Provider.of<UserProvider>(context, listen: false).api;
    final data = await api.getStats();
    setState(() {
      stats = data;
      loading = false;
    });
  }

  Future<void> resetAnswers() async {
    final api = Provider.of<UserProvider>(context, listen: false).api;
    await api.resetAnswers();
    await fetchStats();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Réponses réinitialisées')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistiques')),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Points totaux : ${stats['total'] ?? 0}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text('Points par phase :', style: TextStyle(fontSize: 18)),
                  ...((stats['by_phase'] ?? []).map<Widget>(
                    (p) => ListTile(
                      title: Text(p['title']),
                      trailing: Text('${p['total_points']} pts'),
                    ),
                  )),
                  SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: resetAnswers,
                      child: Text('Réinitialiser mes réponses'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
