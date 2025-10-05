import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//import '../providers/user_provider.dart';

class QuizScreen extends StatefulWidget {
  final Map theme;
  QuizScreen({required this.theme});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<dynamic> questions = [];
  Map<int, List<int>> answers = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    /* final api = Provider.of<UserProvider>(context, listen: false).api;
    final data = await api.getQuestions(widget.theme['id']);
    setState(() {
      questions = data;
      loading = false;
    }); */
  }

  void toggleAnswer(int questionId, int optionId, bool multiple) {
    setState(() {
      if (multiple) {
        answers[questionId] ??= [];
        if (answers[questionId]!.contains(optionId)) {
          answers[questionId]!.remove(optionId);
        } else {
          answers[questionId]!.add(optionId);
        }
      } else {
        answers[questionId] = [optionId];
      }
    });
  }

  Future<void> submit() async {
    //final api = Provider.of<UserProvider>(context, listen: false).api;
    List<Map<String, dynamic>> payload = questions
        .map(
          (q) => {
            'question_id': q['id'],
            'selected_option_ids': answers[q['id']] ?? [],
          },
        )
        .toList();
    //final result = await api.submitAnswers(widget.theme['id'], payload);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Résultats'),
        //content: Text('Points obtenus: ${result['total_points_awarded']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.theme['title'])),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16),
              children: questions
                  .map(
                    (q) => Card(
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              q['text'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            ...q['options'].map<Widget>(
                              (opt) => CheckboxListTile(
                                title: Text(opt['text']),
                                value:
                                    answers[q['id']]?.contains(opt['id']) ??
                                    false,
                                onChanged: (_) => toggleAnswer(
                                  q['id'],
                                  opt['id'],
                                  q['multiple'],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: submit,
      ),
    );
  }
}
