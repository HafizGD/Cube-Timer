import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/solve.dart';
import '../utils/averages_calculator.dart';
import '../utils/scramble_generator.dart';
import '../utils/time_formatter.dart';
import '../widgets/scramble_widget.dart';
import '../widgets/timer_display.dart';

enum TimerPhase { idle, inspection, solving }

class TimerScreen extends StatefulWidget {
  const TimerScreen({
    super.key,
    required this.solves,
    required this.onSolveRecorded,
  });

  final List<Solve> solves;
  final ValueChanged<Solve> onSolveRecorded;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen>
    with WidgetsBindingObserver {
  TimerPhase _phase = TimerPhase.idle;
  Timer? _inspectionTimer;
  Timer? _solvingTimer;
  late final Stopwatch _stopwatch;

  int _inspectionRemaining = 15;
  int _displayMilliseconds = 0;
  int _lastSolveTimeMs = 0;

  String _scramble = ScrambleGenerator.generate3x3();
  bool _tapLocked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _stopwatch = Stopwatch();
    ServicesBinding.instance.keyboard.addHandler(_handleKeyEvent);

    if (widget.solves.isNotEmpty &&
        widget.solves.first.timeInMilliseconds != null) {
      _lastSolveTimeMs = widget.solves.first.timeInMilliseconds!;
    }
  }

  @override
  void dispose() {
    ServicesBinding.instance.keyboard.removeHandler(_handleKeyEvent);
    WidgetsBinding.instance.removeObserver(this);
    _inspectionTimer?.cancel();
    _solvingTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (_phase == TimerPhase.solving) {
        _forceDNF();
      } else if (_phase == TimerPhase.inspection) {
        _finishInspectionAsDNF();
      }
    }
  }

  // ================= KEYBOARD & TOUCH =================

  bool _handleKeyEvent(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.space) {
      if (event is KeyDownEvent) {
        if (_phase == TimerPhase.solving) {
          _stopSolving(recordAsDNF: false);
        }
      } else if (event is KeyUpEvent) {
        if (_phase != TimerPhase.solving) {
          _handleTap();
        }
      }
      return true;
    }
    return false;
  }

  void _lockTap([int ms = 120]) {
    _tapLocked = true;
    Future.delayed(Duration(milliseconds: ms), () {
      if (mounted) {
        setState(() => _tapLocked = false);
      }
    });
  }

  // ================= TIMER LOGIC =================

  void _handleTap() {
    if (_tapLocked) return;

    switch (_phase) {
      case TimerPhase.idle:
        _startInspection();
        break;
      case TimerPhase.inspection:
        _startSolving();
        break;
      case TimerPhase.solving:
        _stopSolving(recordAsDNF: false);
        break;
    }
  }

  void _startInspection() {
    _lockTap();
    _inspectionTimer?.cancel();

    setState(() {
      _phase = TimerPhase.inspection;
      _inspectionRemaining = 15;
    });

    _inspectionTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_inspectionRemaining <= 1) {
          timer.cancel();
          _finishInspectionAsDNF();
        } else {
          setState(() => _inspectionRemaining--);
        }
      },
    );
  }

  void _startSolving() {
    _lockTap();
    _inspectionTimer?.cancel();

    _stopwatch
      ..reset()
      ..start();

    setState(() => _phase = TimerPhase.solving);

    _solvingTimer = Timer.periodic(
      const Duration(milliseconds: 10),
      (_) {
        setState(() {
          _displayMilliseconds = _stopwatch.elapsedMilliseconds;
        });
      },
    );
  }

  void _stopSolving({required bool recordAsDNF}) {
    _solvingTimer?.cancel();
    _stopwatch.stop();
    _lockTap(500);

    final solve = Solve(
      scramble: _scramble,
      isDNF: recordAsDNF,
      timeInMilliseconds:
          recordAsDNF ? null : _stopwatch.elapsedMilliseconds,
      timestamp: DateTime.now(),
    );

    widget.onSolveRecorded(solve);
    _prepareNextSolve();
  }

  void _forceDNF() => _stopSolving(recordAsDNF: true);

  void _finishInspectionAsDNF() {
    if (_phase != TimerPhase.inspection) return;

    final solve = Solve(
      scramble: _scramble,
      isDNF: true,
      timeInMilliseconds: null,
      timestamp: DateTime.now(),
    );

    widget.onSolveRecorded(solve);
    _prepareNextSolve();
  }

  void _prepareNextSolve() {
    _inspectionTimer?.cancel();
    _solvingTimer?.cancel();
    _stopwatch.reset();

    if (widget.solves.isNotEmpty &&
        widget.solves.first.timeInMilliseconds != null) {
      _lastSolveTimeMs = widget.solves.first.timeInMilliseconds!;
    }

    setState(() {
      _phase = TimerPhase.idle;
      _displayMilliseconds = 0;
      _inspectionRemaining = 15;
      _scramble = ScrambleGenerator.generate3x3();
    });
  }

  @override
  void didUpdateWidget(covariant TimerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.solves.isNotEmpty) {
      final ms = widget.solves.first.timeInMilliseconds;
      if (ms != null && ms != _lastSolveTimeMs) {
        setState(() => _lastSolveTimeMs = ms);
      }
    } else if (_lastSolveTimeMs != 0) {
      setState(() => _lastSolveTimeMs = 0);
    }
  }

  String get _timeText {
    if (_phase == TimerPhase.solving) {
      return TimeFormatter.formatDuration(
        Duration(milliseconds: _displayMilliseconds),
      );
    }

    if (_phase == TimerPhase.inspection) {
      return TimeFormatter.formatInspection(_inspectionRemaining);
    }

    if (_lastSolveTimeMs > 0) {
      return TimeFormatter.formatDuration(
        Duration(milliseconds: _lastSolveTimeMs),
      );
    }

    return '00:00.00';
  }

  String get _subtitle {
    switch (_phase) {
      case TimerPhase.idle:
        return 'Tap layar atau tekan SPACE untuk mulai inspeksi';
      case TimerPhase.inspection:
        return 'Inspeksi: Tap layar atau tekan SPACE untuk mulai';
      case TimerPhase.solving:
        return 'Menyelesaikan... Tekan SPACE atau tap untuk berhenti';
    }
  }

  // ================= UI LAYOUTS =================

  Widget _buildIdleLayout() {
    final averages = {
      'Ao5': AveragesCalculator.averageLabel(widget.solves, 5),
      'Ao12': AveragesCalculator.averageLabel(widget.solves, 12),
      'Ao50': AveragesCalculator.averageLabel(widget.solves, 50),
      'Ao100': AveragesCalculator.averageLabel(widget.solves, 100),
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScrambleWidget(scramble: _scramble),
            Expanded(
              child: Center(
                child: TimerDisplay(
                  timeText: _timeText,
                  subtitle: _subtitle,
                  color: Colors.white,
                ),
              ),
            ),
            Center(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: averages.entries
                    .map(
                      (e) => Chip(
                        label: Text(
                          '${e.key}: ${e.value}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        backgroundColor: const Color(0xFF222222),
                        side: const BorderSide(color: Colors.white12),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInspectionLayout() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.amberAccent.withValues(alpha: 0.4)),
              ),
              child: const Text(
                'INSPEKSI',
                style: TextStyle(
                  color: Colors.amberAccent,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 20),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _timeText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 110,
                  fontWeight: FontWeight.bold,
                  color: Colors.amberAccent,
                  fontFeatures: [
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _subtitle,
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSolvingLayout() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _timeText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: Colors.tealAccent,
                fontFeatures: [
                  FontFeature.tabularFigures(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: switch (_phase) {
        TimerPhase.idle => _buildIdleLayout(),
        TimerPhase.inspection => _buildInspectionLayout(),
        TimerPhase.solving => _buildSolvingLayout(),
      },
    );
  }
}
