import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:trainixprogram/models/scoring_transparency.dart';
import 'package:trainixprogram/models/session_score.dart';
import 'package:trainixprogram/models/simulation_history.dart';
import 'package:trainixprogram/screens/report_ui/report_ui.dart';
import 'package:trainixprogram/screens/session_report_screen.dart';
import 'package:trainixprogram/widgets/score_scale_bar.dart';
import 'package:trainixprogram/widgets/user_facing_messages.dart';

class PerformanceStatsPanel extends StatelessWidget {
  const PerformanceStatsPanel({super.key});

  static const double passBar = 7.0;
  static const double strongBar = 8.5;

  String stage(double avg) {
    if (avg >= strongBar) return 'Job-ready path';
    if (avg >= passBar) return 'Passing trainee';
    if (avg >= 5) return 'Developing trainee';
    return 'Newbie';
  }

  Color stageColor(double avg) {
    if (avg >= strongBar) return AppColors.primaryText();
    if (avg >= passBar) return AppColors.secondaryText();
    if (avg >= 5) return AppColors.warningText();
    return AppColors.errorStrongText();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SimulationHistoryProvider>(
      builder: (context, history, _) {
        final liveSessions =
            history.sessions.where((s) => !isDebugSession(s)).toList();
        // Match Session History order: newest sessions first, then customers
        // within each session (latest customer first). Avoids flat eval order
        // drifting from what the history list shows.
        final liveEvals = <SessionEvaluation>[
          for (final s in liveSessions)
            for (final e in s.evaluations.reversed)
              if (!isDebugEvaluation(e)) e,
        ];

        if (liveEvals.isEmpty && liveSessions.isEmpty) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.insights_outlined,
                      size: 42,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.35),
                    ),
                    const Gap(12),
                    Text(
                      'No practice activity yet',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const Gap(6),
                    Text(
                      'Debug and sample runs are hidden. Finish a real simulation session to see scores and trends here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.55),
                        height: 1.4,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final avg = liveEvals.isEmpty
            ? 0.0
            : liveEvals.map((e) => e.overallScore).reduce((a, b) => a + b) /
                liveEvals.length;
        final rated = liveEvals.where((e) => e.customerRating != null).toList();
        final csat = rated.isEmpty
            ? null
            : rated
                    .map((e) => e.customerRating!.toDouble())
                    .reduce((a, b) => a + b) /
                rated.length;
        final color = stageColor(avg);
        final cats = SharedCompetencies.selectors;
        final catAvgs = <String, double>{
          for (final c in cats)
            c.$1: liveEvals.isEmpty
                ? 0.0
                : liveEvals.map(c.$2).reduce((a, b) => a + b) /
                    liveEvals.length,
        };
        final weakest = catAvgs.entries.reduce(
          (a, b) => a.value <= b.value ? a : b,
        );
        final strongest = catAvgs.entries.reduce(
          (a, b) => a.value >= b.value ? a : b,
        );
        final passCount =
            liveEvals.where((e) => e.overallScore >= passBar).length;
        final passRate = liveEvals.isEmpty ? 0.0 : passCount / liveEvals.length;
        final bestScore = liveEvals.isEmpty
            ? 0.0
            : liveEvals
                .map((e) => e.overallScore)
                .reduce((a, b) => a > b ? a : b);

        final strengths = <String>{};
        final improvements = <String>{};
        for (final e in liveEvals) {
          for (final s in e.strengths) {
            final cleaned = friendlyEvalText(s);
            if (cleaned.isNotEmpty) strengths.add(cleaned);
          }
          for (final s in e.areasForImprovement) {
            final cleaned = friendlyEvalText(s);
            if (cleaned.isNotEmpty) improvements.add(cleaned);
          }
        }

        final bandCounts = <String, int>{
          'Excellent': 0,
          'Good': 0,
          'Developing': 0,
          'Needs work': 0,
        };
        for (final e in liveEvals) {
          final s = e.overallScore;
          if (s >= strongBar) {
            bandCounts['Excellent'] = bandCounts['Excellent']! + 1;
          } else if (s >= passBar) {
            bandCounts['Good'] = bandCounts['Good']! + 1;
          } else if (s >= 5) {
            bandCounts['Developing'] = bandCounts['Developing']! + 1;
          } else {
            bandCounts['Needs work'] = bandCounts['Needs work']! + 1;
          }
        }

        final recent = liveSessions.take(10).toList().reversed.toList();
        final sortedSkills = catAvgs.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        // Oldest -> newest session averages per category (last 12 live sessions).
        final seriesSessions =
            liveSessions.take(12).toList().reversed.toList();
        final categorySeries = <String, List<double>>{
          for (final c in cats)
            c.$1: [
              for (final s in seriesSessions)
                if (s.evaluations.where((e) => !isDebugEvaluation(e)).isNotEmpty)
                  s.evaluations
                          .where((e) => !isDebugEvaluation(e))
                          .map(c.$2)
                          .reduce((a, b) => a + b) /
                      s.evaluations.where((e) => !isDebugEvaluation(e)).length,
            ],
        };

        return _DashboardScroll(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _heroCard(
                      context,
                      avg: avg,
                      color: color,
                      stageLabel: stage(avg),
                      customerCount: liveEvals.length,
                      sessionCount: liveSessions.length,
                    ),
                    const Gap(14),
                    _kpiRow(
                      context,
                      sessions: liveSessions.length,
                      customers: liveEvals.length,
                      csat: csat,
                      passRate: passRate,
                      passCount: passCount,
                      best: bestScore,
                    ),
                    const Gap(14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 720;
                        final trend = _trendCard(context, recent);
                        final passDonut = _passDonutCard(
                          context,
                          passRate: passRate,
                          passCount: passCount,
                          total: liveEvals.length,
                          bands: bandCounts,
                        );
                        if (wide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: trend),
                              const Gap(12),
                              Expanded(flex: 2, child: passDonut),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            trend,
                            const Gap(12),
                            passDonut,
                          ],
                        );
                      },
                    ),
                    const Gap(14),
                    _generalAnalysisCard(
                      context,
                      strongest: strongest,
                      weakest: weakest,
                      strengths: strengths.take(5).toList(),
                      improvements: improvements.take(5).toList(),
                      avg: avg,
                      passRate: passRate,
                      categoryAvgs: sortedSkills,
                      categorySeries: categorySeries,
                    ),
                    const Gap(14),
                    _rubricExplainerCard(context),
                    const Gap(14),
                    _skillsCard(context, sortedSkills),
                    const Gap(14),
                    _channelSkillsCard(context, liveEvals),
                    const Gap(14),
                    _sectionTitle(
                      context,
                      Icons.people_outline_rounded,
                      'Recent customers',
                      AppColors.primaryText(),
                    ),
                    const Gap(10),
                    ...liveEvals.take(6).map((e) {
                      final c = stageColor(e.overallScore);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _linkCard(
                          context,
                          title: e.customerName.isEmpty
                              ? 'Customer'
                              : friendlyCustomerName(e.customerName),
                          subtitle:
                              '${e.channel.toUpperCase()} · ${e.sector} · ${e.overallScore.toStringAsFixed(1)}'
                              '${e.problem.isEmpty ? "" : " · ${e.problem}"}',
                          color: c,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    SessionReportScreen(evaluations: [e]),
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _heroCard(
    BuildContext context, {
    required double avg,
    required Color color,
    required String stageLabel,
    required int customerCount,
    required int sessionCount,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          reportScoreRing(context,
              score: avg, color: color, size: 100, stroke: 9),
          const Gap(20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: color),
                      ),
                      child: Text(
                        stageLabel.toUpperCase(),
                        style: TextStyle(
                          color: color,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.elevated(context),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$sessionCount sessions · $customerCount customers',
                        style: TextStyle(
                          color: AppColors.textSecondary(context),
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(10),
                Text(
                  'Overall practice average',
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  avg >= strongBar
                      ? 'Strong practice results. Keep polishing weaker skills, then treat this as hiring-ready practice.'
                      : avg >= passBar
                          ? 'At or above the practice pass mark (7.0). Build consistency with more full sessions.'
                          : avg >= 5
                              ? 'Mixed results. Stay with guided practice and focus on the lowest skill scores below.'
                              : 'Early stage. Use Mini Training and the Script Guide on every simulation before free practice.',
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kpiRow(
    BuildContext context, {
    required int sessions,
    required int customers,
    required double? csat,
    required double passRate,
    required int passCount,
    required double best,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < 700;
        final items = [
          _kpiTile(
            context,
            Icons.play_circle_outline_rounded,
            'Sessions',
            '$sessions',
            'Completed runs',
            AppColors.secondaryText(),
          ),
          _kpiTile(
            context,
            Icons.people_outline_rounded,
            'Customers',
            '$customers',
            'Scored interactions',
            AppColors.primaryText(),
          ),
          _kpiTile(
            context,
            Icons.star_rounded,
            'Avg CSAT',
            csat == null ? '—' : '${csat.toStringAsFixed(1)}/5',
            'Customer stars',
            AppColors.warningText(),
          ),
          _kpiTile(
            context,
            Icons.verified_outlined,
            'Pass rate',
            '${(passRate * 100).toStringAsFixed(0)}%',
            '$passCount ≥ $passBar',
            AppColors.secondaryText(),
          ),
          _kpiTile(
            context,
            Icons.emoji_events_outlined,
            'Best',
            best.toStringAsFixed(1),
            'Highest overall',
            AppColors.secondaryText(),
          ),
        ];
        if (narrow) {
          return Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items
                .map(
                  (w) => SizedBox(
                    width: (constraints.maxWidth - 10) / 2,
                    child: w,
                  ),
                )
                .toList(),
          );
        }
        return Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const Gap(10),
              Expanded(child: items[i]),
            ],
          ],
        );
      },
    );
  }

  Widget _kpiTile(
    BuildContext context,
    IconData icon,
    String title,
    String value,
    String hint,
    Color accent,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const Gap(6),
              Text(
                title,
                style: TextStyle(
                  color: AppColors.textSecondary(context),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Gap(8),
          Text(
            value,
            style: TextStyle(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          const Gap(2),
          Text(
            hint,
            style: TextStyle(color: AppColors.textMuted(context), fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _trendCard(BuildContext context, List<PlayedSession> recent) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.show_chart_rounded,
                  size: 18, color: AppColors.secondaryText()),
              Gap(8),
              Text(
                'Session score trend',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Older sessions on the left, newer on the right. Bars use the same level colors as reports.',
            style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                height: 1.35),
          ),
          const Gap(14),
          if (recent.length < 2)
            Text(
              'Complete at least two sessions to see a trend.',
              style: TextStyle(
                  color: AppColors.textSecondary(context), fontSize: 12),
            )
          else
            SizedBox(
              height: 120,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < recent.length; i++) ...[
                    if (i > 0) const Gap(6),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            recent[i].overallScore.toStringAsFixed(1),
                            style: TextStyle(
                              color: stageColor(recent[i].overallScore),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Gap(4),
                          Container(
                            height: (recent[i].overallScore / 10.0 * 78)
                                .clamp(6.0, 78.0),
                            decoration: BoxDecoration(
                              color: stageColor(recent[i].overallScore)
                                  .withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _passDonutCard(
    BuildContext context, {
    required double passRate,
    required int passCount,
    required int total,
    required Map<String, int> bands,
  }) {
    final segments = <_DonutSegment>[
      _DonutSegment(bands['Excellent']!.toDouble(), AppColors.primaryText()),
      _DonutSegment(bands['Good']!.toDouble(), AppColors.secondaryText()),
      _DonutSegment(bands['Developing']!.toDouble(), AppColors.warningText()),
      _DonutSegment(
          bands['Needs work']!.toDouble(), AppColors.errorStrongText()),
    ].where((s) => s.value > 0).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.pie_chart_outline_rounded,
                  size: 18, color: AppColors.secondaryText()),
              Gap(8),
              Text(
                'Score bands',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Pass rate ${(passRate * 100).toStringAsFixed(0)}% · $passCount of $total customers ≥ $passBar',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const Gap(14),
          Row(
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: CustomPaint(
                  painter: _DonutPainter(
                    segments: segments,
                    emptyColor: AppColors.border(context),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(passRate * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            color: AppColors.textPrimary(context),
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          'pass',
                          style: TextStyle(
                            color: AppColors.textSecondary(context),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  children: [
                    _legendRow(context, 'Excellent (8.5+)', bands['Excellent']!,
                        AppColors.primaryText()),
                    _legendRow(context, 'Good (7.0–8.4)', bands['Good']!,
                        AppColors.secondaryText()),
                    _legendRow(context, 'Developing (5.0–6.9)',
                        bands['Developing']!, AppColors.warningText()),
                    _legendRow(context, 'Needs work (<5)', bands['Needs work']!,
                        AppColors.errorStrongText()),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendRow(
      BuildContext context, String label, int count, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const Gap(8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                  color: AppColors.textSecondary(context), fontSize: 11),
            ),
          ),
          Text(
            '$count',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _channelSkillsCard(
    BuildContext context,
    List<SessionEvaluation> evals,
  ) {
    double? avgOf(Iterable<double> values) {
      final list = values.toList();
      if (list.isEmpty) return null;
      return list.reduce((a, b) => a + b) / list.length;
    }

    final voiceEvals = evals.where((e) => e.channel == 'voice').toList();
    final chatEvals = evals.where((e) => e.channel == 'chat').toList();

    final voiceRows = <(String, double?)>[
      ('Tone', avgOf(voiceEvals.map((e) => e.toneScore))),
      (
        'Confidence',
        avgOf(voiceEvals.map((e) => e.confidenceScore).whereType<double>())
      ),
      (
        'Spoken Clarity',
        avgOf(voiceEvals.map((e) => e.communicationClarityScore)),
      ),
      (
        'Diction',
        avgOf(voiceEvals.map((e) => e.dictionScore).whereType<double>())
      ),
      (
        'Pronunciation',
        avgOf(
          voiceEvals
              .map((e) => e.pronunciationClarityScore)
              .whereType<double>(),
        ),
      ),
      (
        'Pace & Speed',
        avgOf(voiceEvals.map((e) => e.paceAndSpeedScore).whereType<double>()),
      ),
      (
        'Filler Word Usage',
        avgOf(
            voiceEvals.map((e) => e.fillerWordUsageScore).whereType<double>()),
      ),
    ];
    final chatRows = <(String, double?)>[
      (
        'Grammar',
        avgOf(chatEvals.map((e) => e.grammarScore).whereType<double>())
      ),
      (
        'Correct Word Use',
        avgOf(chatEvals.map((e) => e.wordChoiceScore).whereType<double>()),
      ),
      (
        'Communication Clarity',
        avgOf(chatEvals.map((e) => e.communicationClarityScore)),
      ),
      (
        'Error Rate & Accuracy',
        avgOf(
          chatEvals.map((e) => e.errorRateAccuracyScore).whereType<double>(),
        ),
      ),
      (
        'Typing Speed',
        avgOf(chatEvals.map((e) => e.typingSpeedScore).whereType<double>()),
      ),
    ];

    final hasVoice = voiceRows.any((r) => r.$2 != null);
    final hasChat = chatRows.any((r) => r.$2 != null);
    if (!hasVoice && !hasChat) return const SizedBox.shrink();

    Widget section(BuildContext context, String title, Color accent,
        IconData icon, List<(String, double?)> rows) {
      final visible = rows.where((r) => r.$2 != null).toList();
      if (visible.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const Gap(6),
              Text(
                title,
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const Gap(10),
          ...visible.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _DashboardRubricSkillTile(
                label: e.$1,
                score: e.$2!,
                color: stageColor(e.$2!),
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.tune_rounded,
                  size: 18, color: AppColors.secondaryText()),
              Gap(8),
              Text(
                'Channel skill averages',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Voice delivery and Non-Voice language categories, scored separately from the 10 shared overall skills. These channel scores do not change your overall. Expand a skill for criteria, possible deductions, and source notes.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          if (hasVoice) ...[
            const Gap(14),
            if (voiceRows.where((r) => r.$2 != null).length >= 3) ...[
              _SkillRadarCard(
                title: 'Voice delivery profile',
                subtitle:
                    'Tone, confidence, clarity, diction, pronunciation, and related delivery scores. Outer ring is 10.',
                skills: voiceRows
                    .where((r) => r.$2 != null)
                    .map((r) => MapEntry(r.$1, r.$2!))
                    .toList(),
                accent: AppColors.primaryText(),
              ),
              const Gap(12),
            ],
            section(
              context,
              'Voice delivery',
              AppColors.primaryText(),
              Icons.mic_rounded,
              voiceRows,
            ),
          ],
          if (hasChat) ...[
            const Gap(14),
            if (chatRows.where((r) => r.$2 != null).length >= 3) ...[
              _SkillRadarCard(
                title: 'Non-Voice language profile',
                subtitle:
                    'Grammar, word use, clarity, accuracy, and typing scores. Outer ring is 10.',
                skills: chatRows
                    .where((r) => r.$2 != null)
                    .map((r) => MapEntry(r.$1, r.$2!))
                    .toList(),
                accent: AppColors.secondaryText(),
              ),
              const Gap(12),
            ],
            section(
              context,
              'Non-Voice language',
              AppColors.secondaryText(),
              Icons.chat_bubble_outline_rounded,
              chatRows,
            ),
          ],
        ],
      ),
    );
  }

  Widget _skillsCard(
    BuildContext context,
    List<MapEntry<String, double>> sortedSkills,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.grid_view_rounded,
                  size: 18, color: AppColors.secondaryText()),
              Gap(8),
              Text(
                'Rubric breakdown',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Rubric view: criteria and deductions for each skill. Trends and session-to-session comparison live under General analysis below.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const Gap(14),
          if (sortedSkills.length >= 3) ...[
            _SkillRadarCard(
              title: 'Skill profile',
              subtitle:
                  'Shape of your 10 shared competencies. Outer ring is 10.',
              skills: sortedSkills,
              accent: AppColors.secondaryText(),
            ),
            const Gap(14),
          ],
          ...sortedSkills.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _DashboardRubricSkillTile(
                label: e.key,
                score: e.value,
                color: stageColor(e.value),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _generalAnalysisCard(
    BuildContext context, {
    required MapEntry<String, double> strongest,
    required MapEntry<String, double> weakest,
    required List<String> strengths,
    required List<String> improvements,
    required double avg,
    required double passRate,
    required List<MapEntry<String, double>> categoryAvgs,
    required Map<String, List<double>> categorySeries,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology_outlined,
                  size: 18, color: AppColors.secondaryText()),
              Gap(8),
              Text(
                'General analysis',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(10),
          Builder(
            builder: (context) {
              final narrative = GeneralAnalysisNarrative.fromCategorySeries(
                categorySeries,
                strongest: strongest,
                weakest: weakest,
                avg: avg,
                passRate: passRate,
              );
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      narrative.headline,
                      style: TextStyle(
                        color: AppColors.textPrimary(context),
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const Gap(6),
                    Text(
                      narrative.body,
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: _miniStat(
                  context,
                  'Strongest skill',
                  strongest.key,
                  strongest.value.toStringAsFixed(1),
                  AppColors.primaryText(),
                  ScoringTransparency.iconFor(strongest.key),
                ),
              ),
              const Gap(10),
              Expanded(
                child: _miniStat(
                  context,
                  'Focus skill',
                  weakest.key,
                  weakest.value.toStringAsFixed(1),
                  AppColors.warningText(),
                  ScoringTransparency.iconFor(weakest.key),
                ),
              ),
            ],
          ),
          if (categoryAvgs.isNotEmpty) ...[
            const Gap(12),
            _CollapsibleCategoryScores(
              categories: categoryAvgs,
              categorySeries: categorySeries,
              colorFor: stageColor,
              subtitle:
                  'Expand a skill to see the numbers in plain language: latest score, previous score, pass mark, and how the change is calculated.',
              seriesLabel: 'Sessions',
            ),
          ],
          const Gap(12),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 640;
              final well = _focusListCard(
                context: context,
                title: 'What went well',
                icon: Icons.check_circle_outline_rounded,
                accent: AppColors.primaryText(),
                items: strengths,
                empty: 'Strength notes will appear after more scored sessions.',
              );
              final focus = _focusListCard(
                context: context,
                title: 'Focus next',
                icon: Icons.flag_outlined,
                accent: AppColors.warningText(),
                items: improvements,
                empty: 'Practice areas will appear after more scored sessions.',
              );
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: well),
                    const Gap(10),
                    Expanded(child: focus),
                  ],
                );
              }
              return Column(
                children: [
                  well,
                  const Gap(10),
                  focus,
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _miniStat(
    BuildContext context,
    String label,
    String skill,
    String score,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Gap(2),
                Text(
                  skill,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Text(
            score,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _focusListCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color accent,
    required List<String> items,
    required String empty,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const Gap(6),
              Text(
                title,
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const Gap(10),
          if (items.isEmpty)
            Text(
              empty,
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 12,
                height: 1.35,
              ),
            )
          else
            ...items.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(icon, size: 13, color: accent),
                    ),
                    const Gap(6),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(
                          color: AppColors.textSecondary(context),
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _rubricExplainerCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.rule_folder_outlined,
                size: 18,
                color: AppColors.secondaryText(),
              ),
              Gap(8),
              Text(
                'How practice scoring works',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Gap(10),
          Text(
            'Each skill starts at 10. The evaluator deducts only for observed gaps in the transcript, audio, or telemetry. Overall is the average of the 10 shared skills. Pass practice mark is 7.0. Excellent is 8.5 and above. In General analysis, a change like +0.5 means latest score minus the previous session score for that skill (for example 7.7 − 7.2 = +0.5).',
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const Gap(10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.nextTint(context),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.nextTint(context)),
            ),
            child: Text(
              'Evidence rule: if the model cannot cite a concrete line, audio moment, or telemetry value, that category stays at 10 (Full marks). Cuts without evidence are rejected by the app.',
              style: TextStyle(
                color: AppColors.primaryText(),
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ),
          const Gap(10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final level in ScoringTransparency.levels)
                _BandChip(
                  ScoringTransparency.chipText(level),
                  AppColors.readable(Color(level.colorValue), context),
                ),
            ],
          ),
          const Gap(10),
          Text(
            'Expand skill rows above for criteria and deductions. Open a session report for per-customer evidence quotes, suggested stronger lines, and CSAT/AHT detail.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(
      BuildContext context, IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const Gap(8),
        Text(
          title,
          style: TextStyle(
            color: AppColors.textPrimary(context),
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _linkCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          mouseCursor: SystemMouseCursors.click,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.listBase(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: AppColors.textPrimary(context),
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      const Gap(4),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.textSecondary(context),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: color.withValues(alpha: 0.8)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BandChip extends StatelessWidget {
  final String label;
  final Color color;

  const _BandChip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DonutSegment {
  final double value;
  final Color color;
  const _DonutSegment(this.value, this.color);
}

class _DonutPainter extends CustomPainter {
  final List<_DonutSegment> segments;
  final Color emptyColor;

  _DonutPainter({
    required this.segments,
    required this.emptyColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final total = segments.fold<double>(0, (a, b) => a + b.value);
    if (total <= 0) {
      final paint = Paint()
        ..color = emptyColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12;
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.width / 2 - 8,
        paint,
      );
      return;
    }

    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width / 2 - 8,
    );
    var start = -math.pi / 2;
    for (final seg in segments) {
      final sweep = (seg.value / total) * 2 * math.pi;
      final paint = Paint()
        ..color = seg.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) => true;
}

class _CollapsibleCategoryScores extends StatefulWidget {
  final List<MapEntry<String, double>> categories;
  final Map<String, List<double>> categorySeries;
  final Color Function(double score) colorFor;
  final String subtitle;
  final String seriesLabel;
  final bool initiallyOpen;

  const _CollapsibleCategoryScores({
    required this.categories,
    required this.categorySeries,
    required this.colorFor,
    required this.subtitle,
    this.seriesLabel = 'Sessions',
    this.initiallyOpen = false,
  });

  @override
  State<_CollapsibleCategoryScores> createState() =>
      _CollapsibleCategoryScoresState();
}

class _CollapsibleCategoryScoresState extends State<_CollapsibleCategoryScores> {
  late bool _open;
  String? _expandedLabel;

  @override
  void initState() {
    super.initState();
    _open = widget.initiallyOpen;
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.categories.length;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              mouseCursor: SystemMouseCursors.click,
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Row(
                  children: [
                    Icon(
                      Icons.view_list_rounded,
                      size: 16,
                      color: AppColors.secondaryText(),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'All categories ($count)',
                            style: TextStyle(
                              color: AppColors.textPrimary(context),
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const Gap(2),
                          Text(
                            widget.subtitle,
                            style: TextStyle(
                              color: AppColors.textMuted(context),
                              fontSize: 11,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      _open
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: AppColors.textSecondary(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_open) ...[
            Divider(height: 1, color: AppColors.border(context)),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                children: [
                  for (var i = 0; i < widget.categories.length; i++) ...[
                    if (i > 0) const Gap(8),
                    _categoryExpandableRow(
                      context,
                      label: widget.categories[i].key,
                      score: widget.categories[i].value,
                      color: widget.colorFor(widget.categories[i].value),
                      series: widget.categorySeries[widget.categories[i].key] ??
                          const [],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _categoryExpandableRow(
    BuildContext context, {
    required String label,
    required double score,
    required Color color,
    required List<double> series,
  }) {
    final expanded = _expandedLabel == label;
    final insight = CategoryTrendInsight.fromSeries(
      series,
      currentOverride: score,
      passBar: SharedCompetencies.passBar,
    );

    return Material(
      color: AppColors.listBase(context),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(10),
        onTap: () => setState(() {
          _expandedLabel = expanded ? null : label;
        }),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: expanded
                  ? color.withValues(alpha: 0.45)
                  : AppColors.border(context),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    ScoringTransparency.iconFor(label),
                    size: 15,
                    color: color,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _statusChip(context, insight.statusLabel, color),
                  const Gap(6),
                  if (insight.vsPrevious != null) ...[
                    _deltaChip(context, insight.vsPrevious!, short: true),
                    const Gap(6),
                  ],
                  Text(
                    score.toStringAsFixed(1),
                    style: TextStyle(
                      color: color,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Gap(4),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: AppColors.textSecondary(context),
                  ),
                ],
              ),
              const Gap(5),
              ScoreScaleBar(
                score: score,
                color: color,
                showMarkerValue: true,
                barHeight: 8,
              ),
              if (expanded) ...[
                const Gap(10),
                Text(
                  insight.summary,
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const Gap(10),
                Text(
                  'How the change numbers are calculated',
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(6),
                Text(
                  'Change = latest score minus the comparison score. Positive means higher than before. Negative means lower.',
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 11,
                    height: 1.35,
                  ),
                ),
                const Gap(8),
                if (insight.vsPreviousExplain != null)
                  _formulaRow(
                    context,
                    title: 'Compared with previous session',
                    result: _signed(insight.vsPrevious!),
                    formula: insight.vsPreviousExplain!,
                    color: _deltaColor(context, insight.vsPrevious!),
                  ),
                if (insight.vsLast3Explain != null) ...[
                  const Gap(6),
                  _formulaRow(
                    context,
                    title: 'Compared with average of up to 3 earlier sessions',
                    result: _signed(insight.vsLast3!),
                    formula: insight.vsLast3Explain!,
                    color: _deltaColor(context, insight.vsLast3!),
                  ),
                ],
                if (insight.vsPassExplain != null) ...[
                  const Gap(6),
                  _formulaRow(
                    context,
                    title: 'Compared with the ${SharedCompetencies.passBar.toStringAsFixed(1)} pass mark',
                    result: _signed(insight.vsPass!),
                    formula: insight.vsPassExplain!,
                    color: insight.vsPass! >= 0
                        ? AppColors.primaryText()
                        : AppColors.warningText(),
                  ),
                ],
                if (insight.vsBestExplain != null) ...[
                  const Gap(6),
                  _formulaRow(
                    context,
                    title: 'Compared with your personal best',
                    result: _signed(insight.vsBest!),
                    formula: insight.vsBestExplain!,
                    color: _deltaColor(context, insight.vsBest!),
                  ),
                ],
                if (insight.low != null && insight.high != null) ...[
                  const Gap(6),
                  _formulaRow(
                    context,
                    title: 'Score range across the chart',
                    result:
                        '${insight.low!.toStringAsFixed(1)} to ${insight.high!.toStringAsFixed(1)}',
                    formula:
                        'Lowest and highest values in the ${widget.seriesLabel.toLowerCase()} shown below.',
                    color: AppColors.textMuted(context),
                  ),
                ],
                if (series.length >= 2) ...[
                  const Gap(12),
                  Text(
                    '${widget.seriesLabel}: older left, newer right. Dashed line marks the ${SharedCompetencies.passBar.toStringAsFixed(1)} pass score.',
                    style: TextStyle(
                      color: AppColors.textMuted(context),
                      fontSize: 11,
                      height: 1.3,
                    ),
                  ),
                  const Gap(10),
                  SizedBox(
                    height: 110,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final passH = (SharedCompetencies.passBar / 10.0 * 64)
                            .clamp(5.0, 64.0);
                        return Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: passH,
                              child: CustomPaint(
                                size: Size(constraints.maxWidth, 1),
                                painter: _DashedLinePainter(
                                  color: AppColors.warningText()
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                for (var i = 0; i < series.length; i++) ...[
                                  if (i > 0) const Gap(4),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          series[i].toStringAsFixed(1),
                                          style: TextStyle(
                                            color: widget.colorFor(series[i]),
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const Gap(3),
                                        Container(
                                          height: (series[i] / 10.0 * 64)
                                              .clamp(5.0, 64.0),
                                          decoration: BoxDecoration(
                                            color: widget
                                                .colorFor(series[i])
                                                .withValues(alpha: 0.9),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ] else ...[
                  const Gap(8),
                  Text(
                    series.isEmpty
                        ? 'No scored history for this skill yet.'
                        : 'One data point only. Finish another ${widget.seriesLabel.toLowerCase().replaceAll(RegExp(r's$'), '')} to unlock side-by-side comparison.',
                    style: TextStyle(
                      color: AppColors.textMuted(context),
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _signed(double v) {
    final sign = v > 0 ? '+' : '';
    return '$sign${v.toStringAsFixed(1)}';
  }

  Color _deltaColor(BuildContext context, double delta) {
    if (delta > 0.05) return AppColors.primaryText();
    if (delta < -0.05) return AppColors.errorStrongText();
    return AppColors.textMuted(context);
  }

  Widget _statusChip(BuildContext context, String label, Color fallback) {
    Color color;
    switch (label) {
      case 'Improving':
      case 'Strong':
        color = AppColors.primaryText();
        break;
      case 'Declining':
      case 'Needs work':
        color = AppColors.errorStrongText();
        break;
      case 'Developing':
        color = AppColors.warningText();
        break;
      default:
        color = AppColors.secondaryText();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _formulaRow(
    BuildContext context, {
    required String title,
    required String result,
    required String formula,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(3),
                Text(
                  formula,
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 11,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Gap(8),
          Text(
            result,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _deltaChip(
    BuildContext context,
    double delta, {
    String? label,
    bool short = false,
  }) {
    final color = _deltaColor(context, delta);
    final text = short
        ? _signed(delta)
        : '${_signed(delta)}${label == null ? '' : ' $label'}';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    const dash = 4.0;
    const gap = 3.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset((x + dash).clamp(0, size.width), 0), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _DashboardRubricSkillTile extends StatefulWidget {
  final String label;
  final double score;
  final Color color;

  const _DashboardRubricSkillTile({
    required this.label,
    required this.score,
    required this.color,
  });

  @override
  State<_DashboardRubricSkillTile> createState() =>
      _DashboardRubricSkillTileState();
}

class _DashboardRubricSkillTileState extends State<_DashboardRubricSkillTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final level = ScoringTransparency.levelFor(widget.score);
    final dim = ScoringTransparency.byLabel(widget.label);
    final meaning = dim?.criterionForScore(widget.score) ?? level.meaning;
    return Material(
      color: AppColors.card(context),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _open = !_open),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _open
                  ? widget.color.withValues(alpha: 0.45)
                  : AppColors.border(context),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    ScoringTransparency.iconFor(widget.label),
                    size: 16,
                    color: widget.color,
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: widget.color.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Text(
                      level.label,
                      style: TextStyle(
                        color: widget.color,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Gap(8),
                  Text(
                    widget.score.toStringAsFixed(1),
                    style: TextStyle(
                      color: widget.color,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Gap(4),
                  Icon(
                    _open
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: AppColors.textSecondary(context),
                  ),
                ],
              ),
              const Gap(8),
              ScoreScaleBar(
                score: widget.score,
                color: widget.color,
                showMarkerValue: true,
                barHeight: 8,
              ),
              if (_open) ...[
                const Gap(10),
                if (dim != null) ...[
                  Text(
                    dim.short,
                    style: TextStyle(
                      color: AppColors.textSecondary(context),
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                  const Gap(8),
                ],
                Text(
                  meaning,
                  style: TextStyle(
                    color: widget.color.withValues(alpha: 0.95),
                    fontSize: 11,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (dim != null && dim.gapExamples.isNotEmpty) ...[
                  const Gap(8),
                  Text(
                    'Gaps: ${dim.gapExamples}',
                    style: TextStyle(
                      color: AppColors.textSecondary(context),
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ],
                if (dim != null && dim.deductionAnchors.isNotEmpty) ...[
                  const Gap(8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.scaffold(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.chipBg(context)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Possible deductions for this skill',
                          style: TextStyle(
                            color: AppColors.textSecondary(context),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Gap(6),
                        ...dim.deductionAnchors.map(
                          (a) => Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text(
                              a,
                              style: TextStyle(
                                color: AppColors.textSecondary(context),
                                fontSize: 11,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ),
                        if (dim.sourceNote.isNotEmpty) ...[
                          const Gap(4),
                          Text(
                            'Source: ${dim.sourceNote}',
                            style: TextStyle(
                              color: AppColors.textMuted(context),
                              fontSize: 10,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                const Gap(6),
                Text(
                  'Session reports add customer-level evidence quotes and suggested stronger lines for each interaction.',
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillRadarCard extends StatelessWidget {
  final List<MapEntry<String, double>> skills;
  final String title;
  final String subtitle;
  final Color? accent;

  _SkillRadarCard({
    required this.skills,
    this.title = 'Skill profile',
    this.subtitle = 'Shape of your strongest competencies. Outer ring is 10.',
    this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final top = skills.take(8).toList();
    final accentColor = accent ?? AppColors.secondaryText();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
          const Gap(4),
          Text(
            subtitle,
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 10,
              height: 1.3,
            ),
          ),
          const Gap(8),
          Center(
            child: SizedBox(
              width: 220,
              height: 220,
              child: CustomPaint(
                painter: _RadarPainter(
                  skills: top,
                  accent: accentColor,
                  gridColor: AppColors.border(context),
                  axisColor: AppColors.borderStrong(context),
                ),
              ),
            ),
          ),
          const Gap(6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: top.map((e) {
              final c = e.value >= 8.5
                  ? AppColors.primaryText()
                  : e.value >= 7
                      ? AppColors.secondaryText()
                      : e.value >= 5
                          ? AppColors.warningText()
                          : AppColors.errorStrongText();
              final short =
                  e.key.length > 18 ? '${e.key.substring(0, 16)}…' : e.key;
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: c,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    '$short ${e.value.toStringAsFixed(1)}',
                    style: TextStyle(
                      color: AppColors.textSecondary(context),
                      fontSize: 10,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final List<MapEntry<String, double>> skills;
  final Color accent;
  final Color gridColor;
  final Color axisColor;

  _RadarPainter({
    required this.skills,
    required this.accent,
    required this.gridColor,
    required this.axisColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (skills.isEmpty) return;
    final n = skills.length;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.38;
    final gridPaint = Paint()
      ..color = gridColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final axisPaint = Paint()
      ..color = axisColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final fillPaint = Paint()
      ..color = accent.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final t in [0.25, 0.5, 0.75, 1.0]) {
      final path = Path();
      for (var i = 0; i < n; i++) {
        final ang = -math.pi / 2 + (2 * math.pi * i / n);
        final p = Offset(
          center.dx + radius * t * math.cos(ang),
          center.dy + radius * t * math.sin(ang),
        );
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    for (var i = 0; i < n; i++) {
      final ang = -math.pi / 2 + (2 * math.pi * i / n);
      final p = Offset(
        center.dx + radius * math.cos(ang),
        center.dy + radius * math.sin(ang),
      );
      canvas.drawLine(center, p, axisPaint);
    }

    final data = Path();
    for (var i = 0; i < n; i++) {
      final ang = -math.pi / 2 + (2 * math.pi * i / n);
      final t = (skills[i].value / 10.0).clamp(0.0, 1.0);
      final p = Offset(
        center.dx + radius * t * math.cos(ang),
        center.dy + radius * t * math.sin(ang),
      );
      if (i == 0) {
        data.moveTo(p.dx, p.dy);
      } else {
        data.lineTo(p.dx, p.dy);
      }
    }
    data.close();
    canvas.drawPath(data, fillPaint);
    canvas.drawPath(data, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) => true;
}

class _DashboardScroll extends StatefulWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  const _DashboardScroll({
    required this.children,
    required this.padding,
  });

  @override
  State<_DashboardScroll> createState() => _DashboardScrollState();
}

class _DashboardScrollState extends State<_DashboardScroll> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      child: ListView(
        controller: _controller,
        padding: widget.padding,
        children: widget.children,
      ),
    );
  }
}
