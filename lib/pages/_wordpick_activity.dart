import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../app/theme/app_theme.dart';

class WordPickActivity extends StatefulWidget {
  final Function(int) onAnswer;
  final Color themeColor;
  final Map<String, dynamic>? question;

  const WordPickActivity({
    Key? key,
    required this.onAnswer,
    required this.themeColor,
    this.question,
  }) : super(key: key);

  @override
  State<WordPickActivity> createState() => WordPickActivityState();
}

class WordPickActivityState extends State<WordPickActivity> {
  final Set<int> selected = {};
  late List<String> words;
  late List<int> correctIndices;
  bool confirmed = false;

  @override
  void initState() {
    super.initState();
    _initWords();
  }

  void _initWords() {
    if (widget.question != null && widget.question!['words'] != null && widget.question!['correct'] != null) {
      words = List<String>.from(widget.question!['words']);
      final correctData = widget.question!['correct'];
      if (correctData is List) {
        // correct is a list of strings
        final correctWords = correctData.cast<String>();
        correctIndices = correctWords
            .map((word) => words.indexOf(word))
            .where((idx) => idx != -1)
            .toList();
      } else {
        // fallback for legacy single-word correct
        correctIndices = [words.indexOf(correctData as String)].where((idx) => idx != -1).toList();
      }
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
      padding: const EdgeInsets.all(16),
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
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 2.0,
                crossAxisSpacing: 8,
                mainAxisSpacing: 10,
              ),
              itemCount: words.length,
              itemBuilder: (context, i) {
                final isCorrect = correctIndices.contains(i);
                final isSelected = selected.contains(i);
                final isWrong = confirmed && isCorrect && !isSelected;
                final isExtra = confirmed && !isCorrect && isSelected;
                final backgroundColor = confirmed
                    ? (isCorrect && isSelected
                        ? Colors.green.withOpacity(0.12)
                        : isWrong
                            ? Colors.red.withOpacity(0.12)
                            : isExtra
                                ? Colors.orange.withOpacity(0.12)
                                : Colors.transparent)
                    : isSelected
                        ? AppTheme.primary.withOpacity(0.08)
                        : Colors.transparent;
                return OutlinedButton(
                  onPressed: () => toggleSelect(i),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: widget.themeColor, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: backgroundColor,
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 4,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    words[i],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: confirmSelection,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.themeColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              child: const Text('Confirm Selection'),
            ),
          ),
        ],
      ),
    );
  }
}
