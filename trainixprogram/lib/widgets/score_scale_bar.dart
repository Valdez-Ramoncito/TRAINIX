import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/components/app_colors.dart';

/// Shared 0-10 score scale with ruler ticks.
///
/// Linear map: position = score / 10 across the full track width.
/// Display score is snapped to 1 decimal so a shown "8.0" sits on the 8 tick.
class ScoreScaleBar extends StatelessWidget {
  final double score;
  final Color color;
  final bool banded;
  final bool showCaption;
  final bool showMarkerValue;
  final double barHeight;

  const ScoreScaleBar({
    super.key,
    required this.score,
    required this.color,
    this.banded = false,
    this.showCaption = false,
    this.showMarkerValue = true,
    this.barHeight = 10,
  });

  /// Snap to 1 decimal so label and position always match.
  static double displayScore(double score) {
    final s = score.clamp(0.0, 10.0);
    return double.parse(s.toStringAsFixed(1));
  }

  @override
  Widget build(BuildContext context) {
    final s = displayScore(score);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final markerRadius = showMarkerValue ? 11.0 : 5.5;
    final topPad = showMarkerValue ? 22.0 : 12.0;
    final tickArea = 12.0;
    final labelH = 16.0;
    final painterH = topPad + barHeight + tickArea;

    final bgTrack = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : AppColors.border(context).withValues(alpha: 0.9);
    final halfTick = isDark
        ? Colors.white.withValues(alpha: 0.4)
        : AppColors.textPrimary(context).withValues(alpha: 0.32);
    final intTick = isDark
        ? Colors.white.withValues(alpha: 0.7)
        : AppColors.textPrimary(context).withValues(alpha: 0.55);
    final majorTick = isDark
        ? Colors.white.withValues(alpha: 0.95)
        : AppColors.textPrimary(context).withValues(alpha: 0.85);
    final stemColor = AppColors.textPrimary(context);
    final labelColor = AppColors.textSecondary(context);

    final bandColors = banded
        ? [
            AppColors.errorStrongText(),
            AppColors.warningText(),
            AppColors.secondaryText(),
            AppColors.primaryText(),
          ]
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: painterH,
          width: double.infinity,
          child: CustomPaint(
            painter: _ScoreScalePainter(
              score: s,
              fillColor: color,
              bgTrack: bgTrack,
              halfTick: halfTick,
              intTick: intTick,
              majorTick: majorTick,
              stemColor: stemColor,
              markerRadius: markerRadius,
              barHeight: barHeight,
              topPad: topPad,
              showMarkerValue: showMarkerValue,
              markerTextColor: color.computeLuminance() > 0.55
                  ? const Color(0xFF1A1A1A)
                  : Colors.white,
              bandColors: bandColors,
            ),
          ),
        ),
        SizedBox(
          height: labelH,
          width: double.infinity,
          child: CustomPaint(
            painter: _ScoreScaleLabelPainter(
              labelColor: labelColor,
            ),
          ),
        ),
        if (showCaption) ...[
          const Gap(4),
          Text(
            'Linear 0-10 scale. The marker is centered on the same value shown in the chip (1 decimal). Medium tick at each whole number.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 10,
              height: 1.3,
            ),
          ),
        ],
      ],
    );
  }
}

class _ScoreScalePainter extends CustomPainter {
  final double score;
  final Color fillColor;
  final Color bgTrack;
  final Color halfTick;
  final Color intTick;
  final Color majorTick;
  final Color stemColor;
  final double markerRadius;
  final double barHeight;
  final double topPad;
  final bool showMarkerValue;
  final Color markerTextColor;
  final List<Color>? bandColors;

  _ScoreScalePainter({
    required this.score,
    required this.fillColor,
    required this.bgTrack,
    required this.halfTick,
    required this.intTick,
    required this.majorTick,
    required this.stemColor,
    required this.markerRadius,
    required this.barHeight,
    required this.topPad,
    required this.showMarkerValue,
    required this.markerTextColor,
    required this.bandColors,
  });

  static const List<double> majors = [0.0, 5.0, 7.0, 9.0, 10.0];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    // Full-width track so 8.0 is exactly 80% of the visible bar.
    final left = 0.0;
    final trackW = size.width;
    final trackTop = topPad;
    final trackRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, trackTop, trackW, barHeight),
      const Radius.circular(5),
    );

    canvas.drawRRect(trackRect, Paint()..color = bgTrack);

    if (bandColors != null && bandColors!.length == 4) {
      final fracs = [0.0, 0.5, 0.7, 0.9, 1.0];
      for (var i = 0; i < 4; i++) {
        final x0 = left + fracs[i] * trackW;
        final x1 = left + fracs[i + 1] * trackW;
        final r = RRect.fromRectAndCorners(
          Rect.fromLTRB(x0, trackTop, x1, trackTop + barHeight),
          topLeft: i == 0 ? const Radius.circular(5) : Radius.zero,
          bottomLeft: i == 0 ? const Radius.circular(5) : Radius.zero,
          topRight: i == 3 ? const Radius.circular(5) : Radius.zero,
          bottomRight: i == 3 ? const Radius.circular(5) : Radius.zero,
        );
        canvas.drawRRect(r, Paint()..color = bandColors![i]);
      }
    } else {
      final fillW = (score / 10.0).clamp(0.0, 1.0) * trackW;
      canvas.save();
      canvas.clipRRect(trackRect);
      canvas.drawRect(
        Rect.fromLTWH(left, trackTop, fillW, barHeight),
        Paint()..color = fillColor,
      );
      canvas.restore();
    }

    // Same mapping for every mark: x = score / 10 * width
    double xFor(double v) => left + (v.clamp(0.0, 10.0) / 10.0) * trackW;

    // Half-point ticks
    final halfPaint = Paint()
      ..color = halfTick
      ..strokeWidth = 1
      ..isAntiAlias = false;
    for (var i = 1; i <= 19; i += 2) {
      final x = xFor(i / 2.0);
      canvas.drawLine(
        Offset(x, trackTop + barHeight),
        Offset(x, trackTop + barHeight + 5),
        halfPaint,
      );
    }

    // Integer ticks (non-major)
    final intPaint = Paint()
      ..color = intTick
      ..strokeWidth = 1.5
      ..isAntiAlias = false;
    for (var i = 1; i <= 9; i++) {
      if (majors.contains(i.toDouble())) continue;
      final x = xFor(i.toDouble());
      canvas.drawLine(
        Offset(x, trackTop + barHeight),
        Offset(x, trackTop + barHeight + 8),
        intPaint,
      );
    }

    // Major ticks
    final majorPaint = Paint()
      ..color = majorTick
      ..strokeWidth = 2
      ..isAntiAlias = false;
    for (final m in majors) {
      final x = xFor(m);
      canvas.drawLine(
        Offset(x, trackTop + barHeight),
        Offset(x, trackTop + barHeight + 11),
        majorPaint,
      );
    }

    // Emphasize the whole-number tick under the current score when it is .0
    final whole = score == score.roundToDouble() ? score : null;
    if (whole != null && whole > 0 && whole < 10) {
      final x = xFor(whole);
      canvas.drawLine(
        Offset(x, trackTop),
        Offset(x, trackTop + barHeight + 11),
        Paint()
          ..color = stemColor.withValues(alpha: 0.35)
          ..strokeWidth = 2
          ..isAntiAlias = false,
      );
    }

    final mx = xFor(score);

    // Stem through the track, centered on score
    canvas.drawLine(
      Offset(mx, trackTop - 4),
      Offset(mx, trackTop + barHeight + 4),
      Paint()
        ..color = stemColor
        ..strokeWidth = 2
        ..isAntiAlias = false,
    );

    final cy = markerRadius;
    canvas.drawCircle(
      Offset(mx, cy),
      markerRadius,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawCircle(Offset(mx, cy), markerRadius, Paint()..color = fillColor);
    canvas.drawCircle(
      Offset(mx, cy),
      markerRadius - 1,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = showMarkerValue ? 2 : 1.5,
    );

    if (showMarkerValue) {
      final label = score == score.roundToDouble()
          ? score.toInt().toString()
          : score.toStringAsFixed(1);
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: markerTextColor,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(mx - tp.width / 2, cy - tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant _ScoreScalePainter old) {
    return old.score != score ||
        old.fillColor != fillColor ||
        old.bgTrack != bgTrack ||
        old.bandColors != bandColors ||
        old.showMarkerValue != showMarkerValue;
  }
}

class _ScoreScaleLabelPainter extends CustomPainter {
  final Color labelColor;

  _ScoreScaleLabelPainter({
    required this.labelColor,
  });

  static const List<double> majors = [0.0, 5.0, 7.0, 9.0, 10.0];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0) return;
    final trackW = size.width;

    for (final m in majors) {
      final label =
          m == m.roundToDouble() ? m.toInt().toString() : m.toStringAsFixed(1);
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: labelColor,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      final x = (m / 10.0) * trackW;
      double dx;
      if (m == 0) {
        dx = 0;
      } else if (m == 10) {
        dx = trackW - tp.width;
      } else {
        dx = x - tp.width / 2;
      }
      tp.paint(canvas, Offset(dx, 1));
    }
  }

  @override
  bool shouldRepaint(covariant _ScoreScaleLabelPainter old) {
    return old.labelColor != labelColor;
  }
}
