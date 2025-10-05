import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'quiz_screen.dart';

class ThemesScreen extends StatefulWidget {
  final Map phase;
  ThemesScreen({required this.phase});

  @override
  _ThemesScreenState createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  List<dynamic> themes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchThemes();
  }

  Future<void> fetchThemes() async {
    final api = ApiService();
    final data = await api.getThemes(widget.phase['id']);
    setState(() {
      themes = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.phase['title'])),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView(
              children: themes
                  .map(
                    (theme) => Card(
                      child: ListTile(
                        title: Text(theme['title']),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuizScreen(theme: theme),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
