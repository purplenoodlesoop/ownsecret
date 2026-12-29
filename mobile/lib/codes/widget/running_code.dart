import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/codes/model/one_time_code.dart";
import "package:ownsecret/codes/store/clock.dart";

class RunningCode extends StatefulWidget {
  const RunningCode({required this.code, super.key});

  final OneTimeCode code;

  @override
  State<RunningCode> createState() => _RunningCodeState();
}

class _RunningCodeState extends State<RunningCode> {
  late final DateTime Function() _clock = Caffeine.of(context).read(clock);

  late final ValueNotifier<DateTime> _now = ValueNotifier(_clock());

  Timer? _ticking;

  @override
  void initState() {
    super.initState();
    _ticking = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _now.value = _clock(),
    );
  }

  @override
  void dispose() {
    _ticking?.cancel();
    _now.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _now,
    builder: (context, _) => _Shown(
      code: widget.code.at(_now.value),
      secondsLeft: widget.code.secondsLeft(_now.value),
      period: widget.code.period,
    ),
  );
}

class _Shown extends StatelessWidget {
  const _Shown({
    required this.code,
    required this.secondsLeft,
    required this.period,
  });

  final String code;

  final int secondsLeft;

  final int period;

  static const _ring = 22.0;

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    final words = Theme.of(context).textTheme;
    final half = (code.length / 2).ceil();
    return Semantics(
      label: "$code, for $secondsLeft more seconds",
      child: ExcludeSemantics(
        child: Wrap(
          spacing: Space.row.size,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              "${code.substring(0, half)} ${code.substring(half)}",
              style: words.titleLarge?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Space.between.size,
              children: [
                SizedBox.square(
                  dimension: _ring,
                  child: CircularProgressIndicator(
                    value: secondsLeft / period,
                    strokeWidth: 3,
                    strokeCap: StrokeCap.round,
                    color: look.said,
                    backgroundColor: look.hush,
                  ),
                ),
                Text("$secondsLeft s", style: words.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
