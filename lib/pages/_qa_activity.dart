import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../app/theme/app_theme.dart';

class QAActivity extends StatefulWidget {
  final Function(int) onAnswer;
  final bool answered;
  final void Function(bool) setAnswered;
  final Color themeColor;
  final Map<String, dynamic>? question;

  const QAActivity({
    Key? key,
    required this.onAnswer,
    required this.answered,
    required this.setAnswered,
    required this.themeColor,
    this.question,
  }) : super(key: key);

  @override
  State<QAActivity> createState() => QAActivityState();
}

class QAActivityState extends State<QAActivity> {
  int? picked;
  int correctIdx = 0;
  List<dynamic> options = [];

  @override
  void initState() {
    super.initState();
    _initQuestion();
  }

  void _initQuestion() {
    if (widget.question != null &&
        widget.question!['options'] != null &&
        widget.question!['correct'] != null) {
      options = List<dynamic>.from(widget.question!['options'] as List);
      final correct = widget.question!['correct'] as String;
      correctIdx = options.indexOf(correct);
      if (correctIdx < 0) {
        // correct not in options, fall back to defaults
        correctIdx = math.Random().nextInt(4);
        options = ['Choice A', 'Choice B', 'Choice C', 'Choice D'];
      }
    } else {
      options = ['Bahay', 'Lupa', 'Tubig', 'Bulan'];
      correctIdx = math.Random().nextInt(4);
    }
  }

  void choose(int i) {
    if (widget.answered || picked != null) return;
    setState(() => picked = i);
    widget.setAnswered(true);
    Future.delayed(const Duration(milliseconds: 700), () {
      widget.onAnswer(i == correctIdx ? 10 : 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final questionText = widget.question != null && widget.question!['question'] != null
        ? widget.question!['question'] as String
        : 'What is "house" in this tribe\'s language?';
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
        boxShadow: [AppTheme.cardShadow ?? BoxShadow()],
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'Q&A Multiple Choice',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.mutedForeground,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              questionText,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...List.generate(options.length, (i) {
              final state = picked == null
                  ? null
                  : i == correctIdx
                      ? true
                      : i == picked
                          ? false
                          : null;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ElevatedButton(
                  onPressed: state != null ? null : () => choose(i),
                  style: ButtonStyle(
                    padding: MaterialStateProperty.all(
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    backgroundColor: MaterialStateProperty.resolveWith(
                      (states) {
                        if (state == true) return Colors.green.withOpacity(0.8);
                        if (state == false) return Colors.red.withOpacity(0.8);
                        if (states.contains(MaterialState.disabled)) {
                          return widget.themeColor.withOpacity(0.5);
                        }
                        return widget.themeColor;
                      },
                    ),
                    foregroundColor: MaterialStateProperty.all(Colors.white),
                    textStyle: MaterialStateProperty.all(
                      const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    overlayColor: MaterialStateProperty.resolveWith(
                      (states) {
                        if (states.contains(MaterialState.pressed)) {
                          return AppTheme.primary.withOpacity(0.15);
                        }
                        return null;
                      },
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${String.fromCharCode(65 + i)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(options[i].toString()),
                      ),
                      if (state != null) const SizedBox(width: 12),
                      if (state == true)
                        const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Icon(Icons.check, color: Colors.green),
                        ),
                      if (state == false)
                        const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Icon(Icons.close, color: Colors.red),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
