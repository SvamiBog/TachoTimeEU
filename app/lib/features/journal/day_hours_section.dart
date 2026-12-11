/// "Hour by hour" in the details of a shift from records: a chart like a
/// tachograph printout (the four activities in lanes on a scale of local
/// hours, the infringements that began in the shift in red and numbered),
/// the list of those infringements and every record of the shift.
///
/// The infringements are the engine's (`violationLog`, the same calculation
/// as "Infringements"); the screen repeats no rule.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tacho_engine/tacho_engine.dart';
import 'package:tachogo/core/l10n/format.dart';
import 'package:tachogo/core/l10n/infringement_text.dart';
import 'package:tachogo/core/l10n/l10n.dart';
import 'package:tachogo/core/theme/app_colors.dart';
import 'package:tachogo/core/theme/app_tokens.dart';
import 'package:tachogo/core/theme/app_typography.dart';
import 'package:tachogo/core/widgets/mode_style.dart';
import 'package:tachogo/core/widgets/sections.dart';
import 'package:tachogo/core/widgets/status_chip.dart';
import 'package:tachogo/data/journal/journal_providers.dart';
import 'package:tachogo/data/violations/violation_providers.dart';
import 'package:tachogo/features/journal/day_hours.dart';
import 'package:tachogo/features/violations/violations_screen.dart';

/// Дорожки диаграммы сверху вниз — как на распечатке тахографа.
const List<DriverMode> dayHoursLanes = [
  DriverMode.driving,
  DriverMode.otherWork,
  DriverMode.availability,
  DriverMode.rest,
];

/// The "Hour by hour" section of a shift from records: the chart, the
/// infringements of the shift and its records.
class DayHoursSection extends ConsumerWidget {
  const new({
    required this.shift,
    required this.recorded,
    required this.now,
    super.key,
  });

  final JournalShift shift;

  /// Смена из записей режимов — та же, что [shift].
  final Shift recorded;

  /// Момент расчёта журнала: до него тянется идущая смена.
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final violations = ref.watch(
      shiftViolationsProvider((
        start: shift.start,
        end: shift.end,
        restEnd: shift.restEnd,
      )),
    );
    final fromCard =
        ref
            .watch(shiftFromCardProvider((start: shift.start, end: shift.end)))
            .value ??
        false;
    final hours = DayHours.of(
      recorded,
      now: now,
      violations: violations.value ?? const [],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.dayHoursTitle),
        _ChartCard(hours: hours, fromCard: fromCard),
        SectionTitle(l.dayProblemsTitle),
        if (violations.hasValue)
          _Problems(hours)
        else if (violations.hasError)
          _ErrorText(l.dayProblemsError)
        else
          const Padding(
            padding: EdgeInsets.all(AppSpacing.cardPadding),
            child: Center(child: CircularProgressIndicator()),
          ),
        const SizedBox(height: AppSpacing.betweenCardsMax),
        _Records(hours),
      ],
    );
  }
}

/// The card with the chart and, for a shift moved in from the driver card,
/// a note saying so.
class _ChartCard extends StatelessWidget {
  const new({required this.hours, required this.fromCard});

  final DayHours hours;
  final bool fromCard;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                container: true,
                label: l.dayHoursSpoken(
                  formatClock(hours.start),
                  formatClock(hours.end),
                ),
                excludeSemantics: true,
                child: DayHoursChart(hours),
              ),
              if (fromCard) ...[
                const SizedBox(height: AppSpacing.s12),
                Row(
                  children: [
                    Icon(
                      Icons.sim_card_outlined,
                      size: 18,
                      color: colors.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.s8),
                    Expanded(
                      child: Text(
                        l.dayHoursFromCard,
                        style: AppTextStyles.small.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The chart: a lane per activity with its tachograph symbol, hour marks
/// under the lanes, the infringements as red bars with numbered badges above
/// them, and the "now" line of a shift that is going on.
class DayHoursChart extends StatelessWidget {
  const new(this.hours, {super.key});

  final DayHours hours;

  /// Высота дорожки и символа режима.
  static const laneHeight = 18.0;

  /// Промежуток между дорожками.
  static const laneGap = 8.0;

  /// Промежуток между меткой часа и соседней.
  static const _markGap = 8.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final scaler = MediaQuery.textScalerOf(context);
    final markStyle = AppTextStyles.numericCaption.copyWith(
      color: colors.textSecondary,
    );
    final badgeStyle = _badgeStyle(colors);
    final mark = _measure('00', markStyle, scaler);
    final badge = math
        .max(
          22,
          _measure('${hours.problems.length}', badgeStyle, scaler).height + 4,
        )
        .toDouble();
    final problemRow = hours.problems.isEmpty ? 0.0 : badge + AppSpacing.s6;
    const lanes = 4 * laneHeight + 3 * laneGap;
    final height = problemRow + lanes + AppSpacing.s6 + mark.height;
    const left = laneHeight + AppSpacing.s8;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - left;
        final maxMarks = math.max(2, width ~/ (mark.width + _markGap));
        final marks = hours.marks(hours.stepFor(maxMarks));
        return SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _ChartPainter(
                    hours: hours,
                    marks: marks,
                    colors: colors,
                    markStyle: markStyle,
                    badgeStyle: badgeStyle,
                    scaler: scaler,
                    left: left,
                    top: problemRow,
                    badge: badge,
                  ),
                ),
              ),
              for (final (i, mode) in dayHoursLanes.indexed)
                Positioned(
                  left: 0,
                  top: problemRow + i * (laneHeight + laneGap),
                  child: ModeIcon(
                    mode,
                    size: laneHeight,
                    color: colors.mode(mode),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  static Size _measure(String text, TextStyle style, TextScaler scaler) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final size = painter.size;
    painter.dispose();
    return size;
  }
}

/// Paints the lanes, the hour grid and marks, the infringements and the
/// "now" line.
class _ChartPainter extends CustomPainter {
  new({
    required this.hours,
    required this.marks,
    required this.colors,
    required this.markStyle,
    required this.badgeStyle,
    required this.scaler,
    required this.left,
    required this.top,
    required this.badge,
  });

  final DayHours hours;
  final List<DateTime> marks;
  final AppColors colors;
  final TextStyle markStyle;
  final TextStyle badgeStyle;
  final TextScaler scaler;

  /// Отступ дорожек слева — место символов режимов.
  final double left;

  /// Верх дорожек: над ними — ряд нарушений.
  final double top;

  /// Диаметр номера нарушения.
  final double badge;

  static const double _lane = DayHoursChart.laneHeight;
  static const double _gap = DayHoursChart.laneGap;

  double get _lanesBottom => top + 4 * _lane + 3 * _gap;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width - left;
    double x(DateTime t) => left + hours.position(t) * width;
    double laneTop(DriverMode mode) =>
        top + dayHoursLanes.indexOf(mode) * (_lane + _gap);

    final track = Paint()..color = colors.surface2;
    for (final mode in dayHoursLanes) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, laneTop(mode), width, _lane),
          const Radius.circular(AppRadius.chip / 2),
        ),
        track,
      );
    }
    final grid = Paint()
      ..color = colors.line
      ..strokeWidth = 1;
    for (final t in marks) {
      canvas.drawLine(Offset(x(t), top), Offset(x(t), _lanesBottom), grid);
    }
    for (final s in hours.stretches) {
      final x1 = x(s.start);
      final x2 = math.max(x(s.end), x1 + 1.5);
      canvas.drawRect(
        Rect.fromLTRB(x1, laneTop(s.mode), x2, laneTop(s.mode) + _lane),
        Paint()..color = colors.mode(s.mode),
      );
    }
    if (hours.ongoing) {
      canvas.drawLine(
        Offset(x(hours.end), top),
        Offset(x(hours.end), _lanesBottom),
        Paint()
          ..color = colors.text
          ..strokeWidth = 1.5,
      );
    }
    _paintProblems(canvas, size, x);
    _paintMarks(canvas, size, x);
  }

  void _paintProblems(Canvas canvas, Size size, double Function(DateTime t) x) {
    final red = colors.errorText;
    final row = top - AppSpacing.s6 - badge / 2;
    var previous = double.negativeInfinity;
    for (final p in hours.problems) {
      final x1 = x(p.start);
      final x2 = math.max(x(p.end), x1 + 2);
      canvas
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTRB(x1, row - 2, x2, row + 2),
            const Radius.circular(AppRadius.chip / 4),
          ),
          Paint()..color = red,
        )
        ..drawLine(
          Offset(x1, row),
          Offset(x1, _lanesBottom),
          Paint()
            ..color = red
            ..strokeWidth = 1.5,
        );
      // Номера одной минуты не налезают друг на друга
      final center = math
          .max(x1, previous + badge + 2)
          .clamp(left + badge / 2, size.width - badge / 2);
      previous = center;
      canvas.drawCircle(Offset(center, row), badge / 2, Paint()..color = red);
      _text(canvas, '${p.number}', badgeStyle, Offset(center, row));
    }
  }

  void _paintMarks(Canvas canvas, Size size, double Function(DateTime t) x) {
    final y = _lanesBottom + AppSpacing.s6;
    for (final t in marks) {
      final painter = _layout(formatClock(t).substring(0, 2), markStyle);
      final dx = (x(t) - painter.width / 2).clamp(
        left,
        size.width - painter.width,
      );
      painter
        ..paint(canvas, Offset(dx, y))
        ..dispose();
    }
  }

  /// Текст по центру точки [center].
  void _text(Canvas canvas, String text, TextStyle style, Offset center) {
    final painter = _layout(text, style);
    painter
      ..paint(canvas, center - Offset(painter.width / 2, painter.height / 2))
      ..dispose();
  }

  TextPainter _layout(String text, TextStyle style) => TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: scaler,
  )..layout();

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.hours != hours ||
      old.marks.length != marks.length ||
      old.colors != colors ||
      old.scaler != scaler ||
      old.top != top;
}

/// The infringements that began in the shift, numbered as on the chart, or
/// "No infringements".
class _Problems extends StatelessWidget {
  const new(this.hours);

  final DayHours hours;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    if (hours.problems.isEmpty) {
      return CardGroup(
        children: [
          CardRow(
            child: Row(
              children: [
                Icon(Icons.check_circle_outline, size: 22, color: colors.rest),
                const SizedBox(width: AppSpacing.s10),
                Expanded(
                  child: Text(l.dayProblemsNone, style: AppTextStyles.rowTitle),
                ),
              ],
            ),
          ),
        ],
      );
    }
    return CardGroup(
      children: [for (final p in hours.problems) _ProblemRow(p)],
    );
  }
}

/// An infringement: its number, what was exceeded, when and by how much.
class _ProblemRow extends StatelessWidget {
  const new(this.problem);

  final HourProblem problem;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final p = problem;
    final infringement = p.violation.infringement;
    final detail = violationDetail(l, infringement);
    final start = formatClock(p.start);
    final time = p.ongoing
        ? start
        : p.endsInShift
        ? '$start → ${formatClock(p.end)}'
        : l.dayProblemSince(start);
    return MergeSemantics(
      child: CardRow(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: _Badge(p.number)),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.infringement(infringement).title,
                    style: AppTextStyles.rowTitle,
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Wrap(
                    spacing: AppSpacing.s8,
                    runSpacing: AppSpacing.s4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        time,
                        style: AppTextStyles.numericCaption.copyWith(
                          color: colors.text,
                        ),
                      ),
                      if (p.ongoing)
                        StatusChip(l.violationsActive, tone: Tone.violation),
                    ],
                  ),
                  if (detail != null) ...[
                    const SizedBox(height: AppSpacing.s4),
                    Text(
                      detail,
                      style: AppTextStyles.body.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Номер нарушения на красном — цифрами JetBrains Mono, как всё время.
TextStyle _badgeStyle(AppColors colors) => AppTextStyles.numericCaption
    .copyWith(color: colors.surface, fontWeight: FontWeight.w700);

/// The number of an infringement in a red circle, as on the chart.
class _Badge extends StatelessWidget {
  const new(this.number);

  final int number;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.errorText,
        borderRadius: BorderRadius.circular(AppRadius.badge),
      ),
      child: Text('$number', style: _badgeStyle(colors)),
    );
  }
}

/// Every record of the shift with its start, end and length; collapsed until
/// the driver opens it.
class _Records extends StatefulWidget {
  const new(this.hours);

  final DayHours hours;

  @override
  State<_Records> createState() => _RecordsState();
}

/// Whether the list of records is open.
class _RecordsState extends State<_Records> {
  var _open = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final stretches = widget.hours.stretches;
    return CardGroup(
      children: [
        Semantics(
          button: true,
          expanded: _open,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            child: CardRow(
              child: Row(
                children: [
                  Expanded(
                    child: Text(l.dayRecords, style: AppTextStyles.rowTitle),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Text(
                    '${stretches.length}',
                    style: AppTextStyles.valueSmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Icon(
                    _open ? Icons.expand_less : Icons.expand_more,
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_open)
          for (final s in stretches) _RecordRow(s),
      ],
    );
  }
}

/// A record: the activity, its start and end, its length.
class _RecordRow extends StatelessWidget {
  const new(this.stretch);

  final HourStretch stretch;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.colors;
    final s = stretch;
    final length = s.end.difference(s.start);
    final name = [l.modeName(s.mode), if (s.ferry) l.ferryOn].join(' · ');
    return MergeSemantics(
      child: CardRow(
        child: Row(
          children: [
            ModeIcon(s.mode, size: 22, color: colors.mode(s.mode)),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.rowTitle),
                  Text(
                    '${formatClock(s.start)} → '
                    '${s.open ? l.journalOngoing : formatClock(s.end)}',
                    style: AppTextStyles.numericCaption.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            DurationText(
              formatHm(length),
              spoken: spokenDuration(l, length),
              style: AppTextStyles.valueSmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// An error in place of the list of infringements.
class _ErrorText extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.textInset),
    child: Text(
      text,
      style: AppTextStyles.body.copyWith(color: context.colors.errorText),
    ),
  );
}
