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
    super.key,
    required this.onAnswer,
    required this.answered,
    required this.setAnswered,
    required this.themeColor,
    this.question,
  });

  @override
  State<QAActivity> createState() => QAActivityState();
}

class QAActivityState extends State<QAActivity> {
  int? picked;
  int correctIdx = 0;

   @override
   void didUpdateWidget(covariant QAActivity oldWidget) {
     super.didUpdateWidget(oldWidget);

     if (oldWidget.question != widget.question) {
       setState(() {
         picked = null;
         correctIdx = 0;
       });

       if (widget.question != null && widget.question!['options'] != null) {
         final options = widget.question!['options'] as List<dynamic>;
         final correct = widget.question!['correct'];
         correctIdx = options.indexOf(correct);
       }
     }
   }

  @override
  void initState() {
    super.initState();
    if (widget.question != null && widget.question!['options'] != null) {
      final options = widget.question!['options'] as List<dynamic>;
      final correct = widget.question!['correct'];
      correctIdx = options.indexOf(correct);
    } else {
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
              widget.question?['question'] ?? 'What is "house" in this tribe language?',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...List.generate(4, (i) {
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
                    padding: WidgetStateProperty.all(
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    backgroundColor: WidgetStateProperty.resolveWith(
                      (states) {
                        if (state == true) return Colors.green.withValues(alpha: 0.8);
                        if (state == false) return Colors.red.withValues(alpha: 0.8);
                        if (states.contains(WidgetState.disabled)) {
                          return widget.themeColor.withValues(alpha: 0.5);
                        }
                        return widget.themeColor;
                      },
                    ),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                    textStyle: WidgetStateProperty.all(
                      const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    overlayColor: WidgetStateProperty.resolveWith(
                      (states) {
                        if (states.contains(WidgetState.pressed)) {
                          return AppTheme.primary.withValues(alpha: 0.15);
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
                          color: AppTheme.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          widget.question != null && widget.question!['options'] != null
                              ? (widget.question!['options'] as List<dynamic>)[i]
                              : 'Choice ${i + 1}: ${["Bahay", "Lupa", "Tubig", "Bulan"][i]}',
                        ),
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

