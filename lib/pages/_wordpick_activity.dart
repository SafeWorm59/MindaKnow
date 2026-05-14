import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../app/theme/app_theme.dart';

class WordPickActivity extends StatefulWidget {
  final Function(int) onAnswer;
  final void Function(bool) setAnswered;
  final Color themeColor;
  final Map<String, dynamic>? question;

  const WordPickActivity({
    super.key,
    required this.onAnswer,
    required this.setAnswered,
    required this.themeColor,
    this.question,
  });

  @override
  State<WordPickActivity> createState() => WordPickActivityState();
}

class WordPickActivityState extends State<WordPickActivity> {
  final Set<int> selected = {};
  late List<String> words;
  late List<int> correctIndices;
  bool confirmed = false;

  @override
  void didUpdateWidget(covariant WordPickActivity oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question != widget.question) {
      setState(() {
        selected.clear();
        confirmed = false;
      });

      _initWords();
    }
  }

  @override
  void initState() {
    super.initState();
    _initWords();
  }

  void _initWords() {
    if (widget.question != null && widget.question!['words'] != null && widget.question!['correct'] != null) {
      words = List<String>.from(widget.question!['words']).where((w) => w.trim().isNotEmpty).toList();
      final correctWords = List<String>.from(widget.question!['correct']).where((w) => w.trim().isNotEmpty).toList();
      correctIndices = correctWords.map((word) => words.indexOf(word)).where((idx) => idx != -1).toList();
    } else {
      words = [
        'Bahay', 'Tubig', 'Kalayo', 'Kayo', // correct 4
        'House', 'Water', 'Fire', 'Tree', // english distractors
        'Apple', 'Book', 'Car', 'Dog', // random distractors
        'Lupa', 'Bato', 'Langit', 'Bulan', // more native distractors
      ];
      correctIndices = [0, 1, 2, 3];
    }
  }

  void toggleSelect(int idx) {
    if (confirmed) return;
    setState(() {
      if (selected.contains(idx)) {
        selected.remove(idx);
      } else {
        selected.add(idx);
      }
    });
  }

  void confirmSelection() {
    if (confirmed) return;
    confirmed = true;
    widget.setAnswered(true);
    int correct = 0;
    for (int idx in correctIndices) {
      if (selected.contains(idx)) correct++;
    }
    Future.delayed(const Duration(milliseconds: 1000), () {
      widget.onAnswer((correct / correctIndices.length * 10).round());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
        boxShadow: [AppTheme.cardShadow ?? BoxShadow()],
      ),
      child: Column(
        children: [
          Text(
            'Select native words',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.mutedForeground,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 3.2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: words.length,
              itemBuilder: (context, i) {
                final isCorrect = correctIndices.contains(i);
                final isSelected = selected.contains(i);
                final isWrong = confirmed && isCorrect && !isSelected;
                final isExtra = confirmed && !isCorrect && isSelected;
                final borderColor = confirmed
                    ? (isCorrect && isSelected
                        ? Colors.green
                        : isWrong
                            ? Colors.red
                            : isExtra
                                ? Colors.orange
                                : AppTheme.border)
                    : isSelected
                        ? AppTheme.primary
                        : AppTheme.border;
                final backgroundColor = confirmed
                    ? (isCorrect && isSelected
                        ? Colors.green.withValues(alpha: 0.12)
                        : isWrong
                            ? Colors.red.withValues(alpha: 0.12)
                            : isExtra
                                ? Colors.orange.withValues(alpha: 0.12)
                                : Colors.transparent)
                    : isSelected
                        ? AppTheme.primary.withValues(alpha: 0.08)
                        : Colors.transparent;
                return ElevatedButton(
                  onPressed: () => toggleSelect(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? widget.themeColor : Colors.transparent,
                    foregroundColor: isSelected ? Colors.white : widget.themeColor,
                    side: BorderSide(
                      color: widget.themeColor,
                      width: isSelected ? 0 : 3,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 12,
                    ),
                    minimumSize: const Size.fromHeight(64),
                  ),
                  child: Text(
                    words[i],
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                    textAlign: TextAlign.center,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: confirmSelection,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.themeColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: const Text('Confirm Selection'),
            ),
          ),
        ],
      ),
    );
  }
}
