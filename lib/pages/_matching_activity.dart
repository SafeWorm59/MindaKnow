import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../app/theme/app_theme.dart';

class MatchingActivity extends StatefulWidget {
  final Function(int) onAnswer;
  final bool answered;
  final Color themeColor;
  final Map<String, dynamic>? question;

  const MatchingActivity({
    Key? key,
    required this.onAnswer,
    required this.answered,
    required this.themeColor,
    this.question,
  }) : super(key: key);

  @override
  State<MatchingActivity> createState() => MatchingActivityState();
}

class MatchingActivityState extends State<MatchingActivity> {
  late List<List<String>> pairs;
  late List<int> rightOrder;
  Map<int, int> leftToRight = {};
  bool isPanning = false;
  Offset? panStart;
  Offset? panEnd;
  int? panningLeft;
  final GlobalKey stackKey = GlobalKey();
  late List<GlobalKey> leftDotKeys;
  late List<GlobalKey> rightDotKeys;

  @override
  void initState() {
    super.initState();
    _initPairs();
    rightOrder = List.generate(pairs.length, (i) => i)..shuffle(math.Random());
    leftDotKeys = List.generate(pairs.length, (_) => GlobalKey());
    rightDotKeys = List.generate(pairs.length, (_) => GlobalKey());
  }

  void _initPairs() {
    if (widget.question != null && widget.question!['pairs'] != null) {
      final questionPairs = widget.question!['pairs'] as List<dynamic>;
      pairs = questionPairs.map((pair) {
        final english = pair['english'] as String;
        final local = (pair['maranao'] ?? pair['local'] ?? pair['native']) as String;
        return [english, local];
      }).toList();
    } else {
      pairs = [
        ['House', 'Bahay'],
        ['Water', 'Tubig'],
        ['Fire', 'Kalayo'],
        ['Tree', 'Kayo'],
      ];
    }
  }

  bool get isComplete => leftToRight.length == pairs.length;

  void _checkComplete() {
    if (isComplete && !widget.answered) {
      int correct = 0;
      for (int left = 0; left < pairs.length; left++) {
        final right = leftToRight[left]!;
        if (rightOrder[right] == left) correct++;
      }
      Future.delayed(const Duration(milliseconds: 800), () {
        widget.onAnswer((correct / pairs.length * 10).round());
      });
    }
  }

  void _startPan(int index, Offset startPosition) {
    setState(() {
      isPanning = true;
      panningLeft = index;
      panStart = _dotPosition(leftDotKeys[index]);
      panEnd = startPosition;
    });
  }

  void _updatePan(Offset position) {
    setState(() {
      panEnd = position;
    });
  }

  void _endPan() {
    if (!isPanning || panEnd == null) return;

    // Check if panEnd is near a right dot
    int? targetIndex;
    for (int i = 0; i < pairs.length; i++) {
      final dotPos = _dotPosition(rightDotKeys[i]);
      if (dotPos != null) {
        final distance = (panEnd! - dotPos).distance;
        if (distance < 30) { // threshold for snapping
          targetIndex = i;
          break;
        }
      }
    }

    setState(() {
      if (targetIndex != null && !leftToRight.values.contains(targetIndex)) {
        leftToRight[panningLeft!] = targetIndex;
        _checkComplete();
      }
      isPanning = false;
      panningLeft = null;
      panStart = null;
      panEnd = null;
    });
  }

  void _removeConnection(int rightIndex) {
    final leftEntry = leftToRight.entries
        .firstWhere((entry) => entry.value == rightIndex, orElse: () => const MapEntry(-1, -1));
    if (leftEntry.key != -1) {
      setState(() {
        leftToRight.remove(leftEntry.key);
      });
    }
  }

  Offset? _dotPosition(GlobalKey key) {
    final RenderBox? stackBox = stackKey.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? dotBox = key.currentContext?.findRenderObject() as RenderBox?;
    if (stackBox != null && dotBox != null && stackBox.hasSize && dotBox.hasSize) {
      return stackBox.globalToLocal(dotBox.localToGlobal(dotBox.size.center(Offset.zero)));
    }
    return null;
  }

  List<MatchConnection> get _connections {
    final connections = leftToRight.entries
        .map((entry) {
          final start = _dotPosition(leftDotKeys[entry.key]);
          final end = _dotPosition(rightDotKeys[entry.value]);
          if (start == null || end == null) return null;
          return MatchConnection(
            start: start,
            end: end,
            isCorrect: rightOrder[entry.value] == entry.key,
          );
        })
        .whereType<MatchConnection>()
        .toList();

    if (isPanning && panStart != null && panEnd != null) {
      connections.add(
        MatchConnection(
          start: panStart!,
          end: panEnd!,
          isCorrect: false,
        ),
      );
    }

    return connections;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
        boxShadow: [AppTheme.cardShadow ?? BoxShadow()],
      ),
      child: Column(
        children: [
          Text(
            'Connect the dots to match words',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.mutedForeground,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isPanning
                ? 'Drag the line to connect to the matching native word.'
                : 'Press and drag from an English dot to connect.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  key: stackKey,
                  children: [
                    CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                      painter: MatchLinePainter(connections: _connections),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              pairs.length,
                              (i) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: 80,
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                                        decoration: BoxDecoration(
                                          color: AppTheme.primary.withOpacity(0.06),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: AppTheme.border),
                                        ),
                                        child: Text(
                                          pairs[i][0],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onPanStart: (details) {
                                        final RenderBox? stackBox = stackKey.currentContext?.findRenderObject() as RenderBox?;
                                        if (stackBox != null) {
                                          _startPan(i, stackBox.globalToLocal(details.globalPosition));
                                        }
                                      },
                                      onPanUpdate: (details) {
                                        final RenderBox? stackBox = stackKey.currentContext?.findRenderObject() as RenderBox?;
                                        if (stackBox != null) {
                                          _updatePan(stackBox.globalToLocal(details.globalPosition));
                                        }
                                      },
                                      onPanEnd: (_) => _endPan(),
                                      child: Container(
                                        key: leftDotKeys[i],
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: leftToRight.containsKey(i)
                                                ? Colors.green
                                                : AppTheme.border,
                                            width: 2,
                                          ),
                                          color: leftToRight.containsKey(i)
                                              ? Colors.green.withOpacity(0.35)
                                              : isPanning && panningLeft == i
                                                  ? AppTheme.primary
                                                  : Colors.transparent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              pairs.length,
                              (i) {
                                final isConnected = leftToRight.values.contains(i);
                                final connectedLeft = leftToRight.entries
                                    .firstWhere(
                                      (entry) => entry.value == i,
                                      orElse: () => const MapEntry(-1, -1),
                                    );
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: isConnected ? () => _removeConnection(i) : null,
                                        child: Container(
                                          key: rightDotKeys[i],
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: isConnected
                                                  ? Colors.green
                                                  : AppTheme.border,
                                              width: 2,
                                            ),
                                            color: isConnected
                                                ? Colors.green.withOpacity(0.35)
                                                : Colors.transparent,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          width: 80,
                                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                                          decoration: BoxDecoration(
                                            color: AppTheme.primary.withOpacity(0.06),
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: AppTheme.border),
                                          ),
                                          child: Text(
                                            pairs[rightOrder[i]][1],
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MatchConnection {
  final Offset start;
  final Offset end;
  final bool isCorrect;

  MatchConnection({
    required this.start,
    required this.end,
    required this.isCorrect,
  });
}

class MatchLinePainter extends CustomPainter {
  final List<MatchConnection> connections;

  MatchLinePainter({required this.connections});

  @override
  void paint(Canvas canvas, Size size) {
    for (final connection in connections) {
      final paint = Paint()
        ..strokeWidth = 6 // thicker line
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..color = connection.isCorrect ? Colors.green : AppTheme.primary;

      final path = Path()
        ..moveTo(connection.start.dx, connection.start.dy)
        ..quadraticBezierTo(
          (connection.start.dx + connection.end.dx) / 2,
          connection.start.dy,
          connection.end.dx,
          connection.end.dy,
        );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(MatchLinePainter oldDelegate) => true;
}
