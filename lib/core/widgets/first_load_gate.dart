import 'package:flutter/widgets.dart';

/// How long a shell tab holds its silhouette. Local data is instant; the
/// pause is so the photograph and cards do not pop in together.
const Duration kShellSkeletonDelay = Duration(milliseconds: 550);

/// Shows [skeleton] until the widget is on-stage and [delay] has elapsed.
///
/// The shell's [IndexedStack] builds every tab up front. Starting the timer
/// in [initState] would burn the delay while the tab is offstage, so the
/// user never sees Discover or Basket load. [TickerMode] is off for hidden
/// tabs; we wait until it turns on.
class FirstLoadGate extends StatefulWidget {
  const FirstLoadGate({
    super.key,
    required this.skeleton,
    required this.child,
    this.delay = kShellSkeletonDelay,
  });

  final Widget skeleton;
  final Widget child;
  final Duration delay;

  @override
  State<FirstLoadGate> createState() => _FirstLoadGateState();
}

class _FirstLoadGateState extends State<FirstLoadGate> {
  bool _ready = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started || _ready) return;
    if (!TickerMode.of(context)) return;
    _started = true;
    Future<void>.delayed(widget.delay, () {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return _ready ? widget.child : widget.skeleton;
  }
}
