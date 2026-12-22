import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:trainixprogram/models/scoring_transparency.dart';
import 'package:trainixprogram/models/session_score.dart';
import 'package:trainixprogram/models/simulation_history.dart';
import 'package:trainixprogram/models/training/training_categories.dart';
import 'package:trainixprogram/screens/report_ui/report_ui.dart';
import 'package:trainixprogram/screens/page/components/mini_training/scenario_practice_screen.dart';
import 'package:trainixprogram/screens/page/mini_training.dart';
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

        // One point per practice session per skill (session average), oldest
        // -> newest. Matches how trainees think about progress over time.
        final chronoSessions = liveSessions.reversed.toList();
        final categoryPoints = <String, List<CategoryScorePoint>>{
          for (final c in cats)
            c.$1: [
              for (var si = 0; si < chronoSessions.length; si++)
                if (chronoSessions[si]
                    .evaluations
                    .where((e) => !isDebugEvaluation(e))
                    .isNotEmpty)
                  CategoryScorePoint(
                    score: () {
                      final live = chronoSessions[si]
                          .evaluations
                          .where((e) => !isDebugEvaluation(e))
                          .toList();
                      return live.map(c.$2).reduce((a, b) => a + b) /
                          live.length;
                    }(),
                    at: chronoSessions[si].completedAt,
                    label: 'Session ${si + 1}',
                    sector: chronoSessions[si].sector.isEmpty
                        ? 'General'
                        : chronoSessions[si].sector,
                    sessionNumber: si + 1,
                  ),
            ],
        };
        final categorySeries = <String, List<double>>{
          for (final e in categoryPoints.entries)
            e.key: e.value.map((p) => p.score).toList(),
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
                      categoryPoints: categoryPoints,
                      liveEvals: liveEvals,
                      sessions: chronoSessions,
                      sessionPoints: [
                        for (var si = 0; si < chronoSessions.length; si++)
                          if (chronoSessions[si]
                              .evaluations
                              .where((e) => !isDebugEvaluation(e))
                              .isNotEmpty)
                            CategoryScorePoint(
                              score: chronoSessions[si].overallScore,
                              at: chronoSessions[si].completedAt,
                              label: 'Session ${si + 1}',
                              sector: chronoSessions[si].sector.isEmpty
                                  ? 'General'
                                  : chronoSessions[si].sector,
                              sessionNumber: si + 1,
                            ),
                      ],
                    ),
                    const Gap(14),
                    _OverviewCollapsibleSection(
                      title: 'How practice scoring works',
                      subtitle: 'Pass mark, evidence rule, and score bands. Optional detail.',
                      icon: Icons.rule_folder_outlined,
                      child: _rubricExplainerCard(context, asBody: true),
                    ),
                    const Gap(14),
                    _OverviewCollapsibleSection(
                      title: 'Rubric breakdown',
                      subtitle: 'Skill averages, radar, and criteria. Expand when you need detail.',
                      icon: Icons.grid_view_rounded,
                      child: _skillsCard(context, sortedSkills, asBody: true),
                    ),
                    const Gap(14),
                    _OverviewCollapsibleSection(
                      title: 'Channel skills',
                      subtitle: 'Voice and chat-specific averages. Expand when relevant.',
                      icon: Icons.tune_rounded,
                      child: _channelSkillsCard(context, liveEvals, asBody: true),
                    ),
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
    List<SessionEvaluation> evals, {
    bool asBody = false,
  }) {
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

    final body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!asBody) ...[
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
          ],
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
      );
    if (asBody) return body;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: body,
    );
  }

  Widget _skillsCard(
    BuildContext context,
    List<MapEntry<String, double>> sortedSkills, {
    bool asBody = false,
  }) {
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!asBody) ...[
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
            'Rubric view: criteria and deductions for each skill. Trends live under General analysis.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const Gap(14),
        ],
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
    );
    if (asBody) return body;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: body,
    );
  }

  Widget _progressVerdictCard(
    BuildContext context,
    GeneralAnalysisNarrative narrative, {
    required Map<String, List<double>> categorySeries,
    required List<CategoryScorePoint> sessionPoints,
    required List<SessionEvaluation> liveEvals,
    required List<PlayedSession> sessions,
  }) {
    final passBar = narrative.passBar;
    final strongBar = SharedCompetencies.strongBar;
    final itemsBySkill = {
      for (final e in narrative.evidenceItems) e.skill: e,
    };

    final board = <_SkillBoardRow>[];
    for (final label in SharedCompetencies.labels) {
      final series = categorySeries[label] ?? const <double>[];
      final latest = series.isEmpty ? null : series.last;
      final average = series.isEmpty
          ? null
          : series.reduce((a, b) => a + b) / series.length;
      final display = average ?? latest;
      final evidence = itemsBySkill[label];
      String level;
      Color color;
      if (display == null) {
        level = 'Not practiced';
        color = AppColors.textMuted(context);
      } else if (display >= strongBar) {
        level = 'Strong';
        color = AppColors.primaryText();
      } else if (display >= passBar) {
        level = 'On track';
        color = AppColors.primaryText();
      } else if (display >= 5.0) {
        level = 'Needs practice';
        color = AppColors.warningText();
      } else {
        level = 'Needs practice';
        color = AppColors.warningText();
      }

      String trend = '';
      if (evidence != null) {
        final shortUp = evidence.delta >= 0.3;
        final shortDown = evidence.delta <= -0.3;
        final trendUp =
            evidence.deltaVsTrend != null && evidence.deltaVsTrend! >= 0.3;
        final trendDown =
            evidence.deltaVsTrend != null && evidence.deltaVsTrend! <= -0.3;
        if (shortUp || trendUp) {
          trend = 'Improving';
        } else if (shortDown || trendDown) {
          trend = 'Softened';
        } else if (series.length >= 2) {
          trend = 'Steady';
        }
      }

      board.add(
        _SkillBoardRow(
          skill: label,
          latest: latest,
          average: average,
          sessions: series.length,
          level: level,
          plain: '',
          color: color,
          evidence: evidence,
          trend: trend,
        ),
      );
    }

    final practiced = board.where((r) => r.displayScore != null).toList();
    final atPass = practiced.where((r) => r.displayScore! >= passBar).length;
    final strongCount =
        practiced.where((r) => r.displayScore! >= strongBar).length;
    final growCount =
        practiced.where((r) => r.displayScore! < passBar).length;
    final totalSkills = SharedCompetencies.labels.length;

    final sessionOveralls =
        sessionPoints.map((p) => p.score).toList(growable: false);
    final sessionCount = sessionOveralls.length;
    final recentWindow = sessionOveralls.length > 5
        ? sessionOveralls.sublist(sessionOveralls.length - 5)
        : sessionOveralls;
    final recentAverage = recentWindow.isEmpty
        ? null
        : recentWindow.reduce((a, b) => a + b) / recentWindow.length;
    final recentPassCount = recentWindow.where((s) => s >= passBar).length;
    final windowLabel = sessionCount > 5
        ? 'Latest 5 of $sessionCount sessions'
        : 'All $sessionCount scored sessions';
    final firstSessionNo =
        sessionPoints.isEmpty ? 0 : sessionPoints.first.sessionNumber;
    final latestSessionNo =
        sessionPoints.isEmpty ? 0 : sessionPoints.last.sessionNumber;
    final scoredSessions = sessions
        .where(
          (s) => s.evaluations.where((e) => !isDebugEvaluation(e)).isNotEmpty,
        )
        .toList();
    double? firstOverall;
    double? latestOverall;
    double? overallChange;
    if (sessionCount >= 1) {
      firstOverall = sessionOveralls.first;
      latestOverall = sessionOveralls.last;
    }
    if (sessionCount >= 2) {
      overallChange = latestOverall! - firstOverall!;
    }

    String supportLine;
    if (sessionCount >= 2 && overallChange != null) {
      final sign = overallChange >= 0 ? '+' : '';
      supportLine =
          'Your average practice score moved from ${firstOverall!.toStringAsFixed(1)} to ${latestOverall!.toStringAsFixed(1)} across $sessionCount sessions (first to latest).';
      if (overallChange.abs() < 0.15) {
        supportLine =
            'Your average practice score is holding near ${latestOverall.toStringAsFixed(1)} across $sessionCount sessions.';
      }
    } else if (sessionCount == 1) {
      supportLine =
          'You have 1 scored session so far (average ${latestOverall!.toStringAsFixed(1)}). Complete another session to see change over time.';
    } else {
      supportLine =
          'Finish a Simulation or Scenario session to unlock your training journey.';
    }

    final label = narrative.progressLabel;
    final Color accent;
    final String verdict;
    final IconData icon;
    if (practiced.isEmpty) {
      accent = AppColors.secondaryText();
      verdict = 'Your journey starts here';
      icon = Icons.hourglass_empty_rounded;
    } else if (label == 'Improving' ||
        (overallChange != null && overallChange >= 0.3)) {
      accent = AppColors.primaryText();
      verdict = "You're making progress";
      icon = Icons.trending_up_rounded;
    } else if (label == 'Ready to grow') {
      accent = AppColors.secondaryText();
      verdict = 'Ready to grow';
      icon = Icons.flag_outlined;
    } else if (label == 'Mixed with wins') {
      accent = AppColors.secondaryText();
      verdict = 'Wins and next steps';
      icon = Icons.compare_arrows_rounded;
    } else if (label == 'Strong and steady') {
      accent = AppColors.primaryText();
      verdict = 'Strong and steady';
      icon = Icons.check_circle_outline_rounded;
    } else if (label == 'On track') {
      accent = AppColors.primaryText();
      verdict = 'You are on track';
      icon = Icons.check_circle_outline_rounded;
    } else if (label == 'Building your base') {
      accent = AppColors.secondaryText();
      verdict = 'Building your base';
      icon = Icons.construction_outlined;
    } else {
      accent = AppColors.primaryText();
      verdict = 'Holding steady';
      icon = Icons.check_circle_outline_rounded;
    }

    // Top improvements: prefer journey delta, else last-call delta
    final movers = narrative.evidenceItems.where((e) {
      final j = e.deltaVsJourney;
      if (j != null && j >= 0.5) return true;
      return e.delta >= 0.5;
    }).toList()
      ..sort((a, b) {
        final aa = a.deltaVsJourney ?? a.delta;
        final bb = b.deltaVsJourney ?? b.delta;
        return bb.compareTo(aa);
      });
    final topMovers = movers.take(3).toList();

    final focusRows = board
        .where((r) => r.displayScore != null && r.displayScore! < passBar)
        .toList()
      ..sort((a, b) => a.displayScore!.compareTo(b.displayScore!));

    String? primaryFocus =
        focusRows.isNotEmpty ? focusRows.first.skill : narrative.focusName;
    int? focusConfidence;
    if (focusRows.isNotEmpty) {
      focusRows.sort((a, b) {
        final ca = _lessonConfidenceForSkill(a.skill) ?? 3;
        final cb = _lessonConfidenceForSkill(b.skill) ?? 3;
        final byConf = ca.compareTo(cb);
        if (byConf != 0) return byConf;
        return a.latest!.compareTo(b.latest!);
      });
      primaryFocus = focusRows.first.skill;
      focusConfidence = _lessonConfidenceForSkill(primaryFocus);
    }

    double bestGain = 0;
    String? bestGainSkill;
    for (final r in practiced) {
      final gain = r.evidence?.deltaVsJourney;
      if (gain != null && gain > bestGain) {
        bestGain = gain;
        bestGainSkill = r.skill;
      }
    }
    const commSkills = [
      'Positive Scripting',
      'Empathy',
      'Active Listening',
      'Communication Clarity',
    ];
    String? strongCommSkill;
    for (final r in practiced) {
      if (r.displayScore! >= strongBar && commSkills.contains(r.skill)) {
        strongCommSkill = r.skill;
        break;
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Your training journey',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
          const Gap(10),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 28, color: accent),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        verdict,
                        style: TextStyle(
                          color: accent,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                      const Gap(6),
                      Text(
                        supportLine,
                        style: TextStyle(
                          color: AppColors.textSecondary(context),
                          fontSize: 13,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (sessionCount >= 1) ...[
            const Gap(14),
            Text(
              'Three views of your progress',
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Gap(4),
            Text(
              'Long term, recent, and how often you meet the pass mark. They stay separate on purpose. One combined score would hide a recent drop or an uneven run.',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                height: 1.35,
              ),
            ),
            const Gap(8),
            Row(
              children: [
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.trending_up_rounded,
                    label: 'Long term',
                    value: overallChange == null
                        ? '—'
                        : '${overallChange >= 0 ? '+' : ''}${overallChange.toStringAsFixed(1)}',
                    hint: sessionCount >= 2
                        ? 'Session $firstSessionNo to session $latestSessionNo'
                        : 'Need 2 scored sessions',
                    color: overallChange == null
                        ? AppColors.textMuted(context)
                        : overallChange >= 0.3
                            ? AppColors.primaryText()
                            : overallChange <= -0.3
                                ? AppColors.warningText()
                                : AppColors.secondaryText(),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.timeline_rounded,
                    label: 'Recent average',
                    value: recentAverage == null
                        ? '—'
                        : '${recentAverage.toStringAsFixed(1)} / 10',
                    hint: windowLabel,
                    color: recentAverage == null
                        ? AppColors.textMuted(context)
                        : stageColor(recentAverage),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.repeat_rounded,
                    label: 'Consistency',
                    value: '$recentPassCount of ${recentWindow.length}',
                    hint:
                        'At or above ${passBar.toStringAsFixed(1)} in the same window',
                    color: recentPassCount == recentWindow.length
                        ? AppColors.primaryText()
                        : recentPassCount == 0
                            ? AppColors.warningText()
                            : AppColors.secondaryText(),
                  ),
                ),
              ],
            ),
            const Gap(8),
            Row(
              children: [
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.fact_check_outlined,
                    label: 'Skills at pass',
                    value: '$atPass of $totalSkills',
                    hint: 'Latest score per skill',
                    color: AppColors.primaryText(),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.workspace_premium_outlined,
                    label: 'Strong skills',
                    value: '$strongCount of $totalSkills',
                    hint:
                        'At or above ${strongBar.toStringAsFixed(1)}',
                    color: AppColors.secondaryText(),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _journeyMetricTile(
                    context,
                    icon: Icons.call_outlined,
                    label: 'Sessions',
                    value: '$sessionCount',
                    hint: 'Scored practice sessions',
                    color: AppColors.secondaryText(),
                  ),
                ),
              ],
            ),
            const Gap(12),
            _milestonesCard(
              context,
              milestones: [
                _MilestoneItem(
                  title: 'First scored session',
                  done: sessionCount >= 1,
                  line: sessionPoints.isEmpty
                      ? 'Finish one Simulation or Scenario session.'
                      : 'Scored on ${_journeyShortDate(sessionPoints.first.at)}.',
                ),
                _MilestoneItem(
                  title: 'First breakthrough',
                  done: bestGain >= 0.5,
                  line: bestGain >= 0.5 && bestGainSkill != null
                      ? '$bestGainSkill up ${bestGain.toStringAsFixed(1)} points since your first scored session.'
                      : 'Raise one skill by 0.5 or more from its first score.',
                ),
                _MilestoneItem(
                  title: 'Consistency builder',
                  done: recentPassCount >= 3,
                  line: recentPassCount >= 3
                      ? '$recentPassCount of ${recentWindow.length} recent sessions at the pass mark or above.'
                      : '${3 - recentPassCount} more passing session${3 - recentPassCount == 1 ? "" : "s"} in your latest ${recentWindow.length} to reach 3.',
                ),
                _MilestoneItem(
                  title: 'Communication stronghold',
                  done: strongCommSkill != null,
                  line: strongCommSkill != null
                      ? '$strongCommSkill is at the strong mark or above.'
                      : 'Raise Empathy, Active Listening, Communication Clarity or Positive Scripting to ${strongBar.toStringAsFixed(1)}.',
                ),
                _MilestoneItem(
                  title: 'All assessed skills on track',
                  done: practiced.length == totalSkills && growCount == 0,
                  line: practiced.length < totalSkills
                      ? '${totalSkills - practiced.length} skill${totalSkills - practiced.length == 1 ? "" : "s"} not practiced yet.'
                      : growCount > 0
                          ? '$growCount skill${growCount == 1 ? "" : "s"} below the ${passBar.toStringAsFixed(1)} pass mark.'
                          : 'All $totalSkills skills are at the pass mark or above.',
                ),
              ],
            ),
          ],
          if (sessionPoints.length >= 2) ...[
            const Gap(12),
            Text(
              'Session averages over time',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Gap(4),
            Text(
              'Each point is one practice session average with date and sector. Scroll for earlier sessions. Click a point to open that session report. The thin line follows the latest 5 points. Sessions can differ by sector and channel, so read small changes with care.',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                height: 1.3,
              ),
            ),
            const Gap(8),
            SizedBox(
              height: 214,
              child: _SessionHistoryChart(
                points: sessionPoints,
                colorFor: stageColor,
                shortDate: _journeyShortDate,
                style: _SessionChartStyle.line,
                onPointTap: (index) {
                  if (index < 0 || index >= scoredSessions.length) return;
                  final evals = scoredSessions[index]
                      .evaluations
                      .where((e) => !isDebugEvaluation(e))
                      .toList();
                  if (evals.isEmpty) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          SessionReportScreen(evaluations: evals),
                    ),
                  );
                },
              ),
            ),
          ],
          const Gap(16),
          Text(
            'Skill development map',
            style: TextStyle(
              color: AppColors.textPrimary(context),
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Gap(4),
          Text(
            'Each card explains what the skill is for and what your latest score means. Pass ${passBar.toStringAsFixed(1)} · Strong ${strongBar.toStringAsFixed(1)}.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const Gap(10),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 520;
              if (!wide) {
                return Column(
                  children: [
                    for (var i = 0; i < board.length; i++) ...[
                      if (i > 0) const Gap(8),
                      _skillMapCard(context, board[i], passBar, liveEvals,
                        categorySeries[board[i].skill] ?? const <double>[]),
                    ],
                  ],
                );
              }
              final rows = <Widget>[];
              for (var i = 0; i < board.length; i += 2) {
                final left = board[i];
                final right = i + 1 < board.length ? board[i + 1] : null;
                rows.add(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _skillMapCard(context, left, passBar, liveEvals,
                            categorySeries[left.skill] ?? const <double>[]),
                      ),
                      const Gap(8),
                      Expanded(
                        child: right == null
                            ? const SizedBox.shrink()
                            : _skillMapCard(
                                context,
                                right,
                                passBar,
                                liveEvals,
                                categorySeries[right.skill] ??
                                    const <double>[]),
                      ),
                    ],
                  ),
                );
                if (i + 2 < board.length) rows.add(const Gap(8));
              }
              return Column(children: rows);
            },
          ),
          const Gap(16),
          _progressMeaningCard(
            context,
            board: board,
            movers: topMovers,
            focus: primaryFocus ?? '',
            strongCount: strongCount,
            totalSkills: totalSkills,
            passBar: passBar,
          ),
          if (topMovers.isNotEmpty) ...[
            const Gap(16),
            Text(
              'Biggest improvements',
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Gap(4),
            Text(
              'Largest gains from a clear baseline (first scored session or recent trend).',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 12,
                height: 1.35,
              ),
            ),
            const Gap(10),
            for (final m in topMovers) ...[
              _biggestImproveCard(context, m),
              const Gap(8),
            ],
          ],
          const Gap(16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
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
                    Icon(
                      Icons.verified_outlined,
                      size: 18,
                      color: AppColors.secondaryText(),
                    ),
                    const Gap(8),
                    Text(
                      'Practice readiness',
                      style: TextStyle(
                        color: AppColors.textPrimary(context),
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const Gap(6),
                Text(
                  'Strong: ${strongBar.toStringAsFixed(1)} or higher. On track: ${passBar.toStringAsFixed(1)} to just below Strong. Needs practice: below ${passBar.toStringAsFixed(1)}. Counts use the latest score per skill.',
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const Gap(10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _readinessChip(
                      context,
                      '$strongCount Strong',
                      '≥ ${strongBar.toStringAsFixed(1)}',
                      AppColors.primaryText(),
                    ),
                    _readinessChip(
                      context,
                      '${atPass - strongCount < 0 ? 0 : atPass - strongCount} On track',
                      'Pass to strong',
                      AppColors.secondaryText(),
                    ),
                    _readinessChip(
                      context,
                      '$growCount Needs practice',
                      '< ${passBar.toStringAsFixed(1)}',
                      AppColors.warningText(),
                    ),
                  ],
                ),
                const Gap(10),
                Text(
                  'Practice readiness only. Not a TESDA grade or workplace certification.',
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Gap(14),
          Container(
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
                    Icon(
                      Icons.play_circle_outline_rounded,
                      size: 18,
                      color: AppColors.textPrimary(context),
                    ),
                    const Gap(6),
                    Text(
                      'Recommended next step',
                      style: TextStyle(
                        color: AppColors.textPrimary(context),
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const Gap(8),
                Text(
                  focusRows.isNotEmpty
                      ? 'Focus skill: $primaryFocus'
                      : growCount == 0 && strongCount < totalSkills
                          ? 'Hold the pass bar, then push more skills to Strong'
                          : strongCount >= totalSkills
                              ? 'Keep consistency across sectors and channels'
                              : 'Keep building session by session',
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  focusRows.isNotEmpty
                      ? (
                          focusConfidence != null && focusConfidence <= 2
                              ? 'Latest $primaryFocus is under the ${passBar.toStringAsFixed(1)} pass mark, and your lesson confidence on that skill is still "${_confidenceLabel(focusConfidence)}". Stay in guided Mini Training for $primaryFocus until you can rate yourself ready alone, then stack Simulation sessions and track only that skill across several sessions. One session is practice, not a finish line.'
                              : 'Latest $primaryFocus is under the ${passBar.toStringAsFixed(1)} pass mark. Open Mini Training for $primaryFocus, finish the short drills, then run Simulation sessions and watch only that skill until it holds above pass for several sessions in a row. One session is practice, not a finish line.'
                        )
                      : growCount == 0 && strongCount < totalSkills
                          ? 'You are at or above pass on the latest session, but only $strongCount of $totalSkills skills are Strong (≥ ${strongBar.toStringAsFixed(1)}). Keep practicing across Finance, Telco, and Tech so the pass holds under different customer pressure. This is ongoing training readiness, not a one-session unlock.'
                          : strongCount >= totalSkills
                              ? 'Latest scores are Strong across the shared skills. Rotate sectors and mix Voice with Non-Voice so the level stays stable. Readiness is a pattern over many sessions, not a single extra call.'
                              : 'Use Mini Training for any soft skill, then stack Simulation sessions. Track All categories below for multi-session trends. Progress is measured across sessions, not by completing one more run.',
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 12,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _journeyMetricTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required String hint,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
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
              Icon(icon, size: 13, color: color),
              const Gap(4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Gap(6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
          const Gap(4),
          Text(
            hint,
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 10,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sessionSparkline(
    BuildContext context,
    List<double> values,
    Color accent,
  ) {
    return _SessionLineChart(values: values, accent: accent);
  }

  Widget _skillMapCard(
    BuildContext context,
    _SkillBoardRow row,
    double passBar,
    List<SessionEvaluation> liveEvals,
    List<double> series,
  ) {
    final score = row.displayScore;
    final scoreText = score == null ? '—' : score.toStringAsFixed(1);
    final scoreCaption = row.sessions >= 2
        ? 'avg of ${row.sessions} sessions'
        : 'out of 10';
    final dim = ScoringTransparency.byLabel(row.skill);
    final purpose = dim?.short ??
        'Contact-center skill used in practice scoring.';
    String meaning;
    if (score == null) {
      meaning = 'No scored practice yet for this skill.';
    } else if (score >= 9.0) {
      meaning = dim?.excellent ??
          'Strong evidence of this skill across practice sessions.';
    } else if (score >= 7.0) {
      meaning = dim?.good ??
          'Solid practice level with only minor gaps.';
    } else if (score >= 5.0) {
      meaning = dim?.developing ??
          'Partial evidence; important pieces are still missing.';
    } else {
      meaning = dim?.needsWork ??
          'Limited evidence so far; priority practice area.';
    }

    final evidence = _skillEvidence(liveEvals, row.skill);
    final passCount = series.where((s) => s >= passBar).length;
    final Color consistencyColor;
    if (series.isEmpty) {
      consistencyColor = AppColors.textMuted(context);
    } else if (passCount == series.length) {
      consistencyColor = AppColors.primaryText();
    } else if (passCount == 0) {
      consistencyColor = AppColors.warningText();
    } else {
      consistencyColor = AppColors.secondaryText();
    }

    String changeText = '';
    if (row.evidence != null) {
      final e = row.evidence!;
      if (e.deltaVsJourney != null && e.deltaVsJourney!.abs() >= 0.3) {
        final s = e.deltaVsJourney! >= 0 ? '+' : '';
        changeText =
            '$s${e.deltaVsJourney!.toStringAsFixed(1)} since your first scored session';
      } else if (e.delta.abs() >= 0.3) {
        final s = e.delta >= 0 ? '+' : '';
        changeText =
            '$s${e.delta.toStringAsFixed(1)} from the previous session';
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: row.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  ScoringTransparency.iconFor(row.skill),
                  size: 18,
                  color: row.color,
                ),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row.skill,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textPrimary(context),
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      purpose,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 11,
                        height: 1.3,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    scoreText,
                    style: TextStyle(
                      color: row.color,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1,
                    ),
                  ),
                  Text(
                    scoreCaption,
                    style: TextStyle(
                      color: AppColors.textMuted(context),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _mapChip(context, row.level, row.color),
              if (row.trend.isNotEmpty)
                _mapChip(
                  context,
                  row.trend,
                  row.trend == 'Improving'
                      ? AppColors.primaryText()
                      : row.trend == 'Softened'
                          ? AppColors.warningText()
                          : AppColors.secondaryText(),
                ),
              if (series.isNotEmpty)
                _mapChip(
                  context,
                  '$passCount of ${series.length} at pass',
                  consistencyColor,
                ),
            ],
          ),
          const Gap(10),
          Text(
            meaning,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
              height: 1.35,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(10),
          _SkillEvidenceCard(
            skill: row.skill,
            color: row.color,
            evidence: evidence,
            strong: evidence?.score != null && evidence!.score! >= 9.0,
            strongSkill: score != null &&
                score >= SharedCompetencies.strongBar,
            fallbackModelLine: dim?.excellent,
            gapLine: score != null && score < passBar
                ? dim?.gapExamples
                : null,
            changeText: changeText,
            series: series,
          ),
        ],
      ),
    );
  }

  Widget _mapChip(BuildContext context, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  _SkillEvidence? _skillEvidence(
    List<SessionEvaluation> evals,
    String skill,
  ) {
    final ordered = <SessionEvaluation>[...evals]
      ..sort((a, b) {
        final byScore = SharedCompetencies.scoreOf(b, skill)
            .compareTo(SharedCompetencies.scoreOf(a, skill));
        if (byScore != 0) return byScore;
        return b.evaluatedAt.compareTo(a.evaluatedAt);
      });
    SessionEvaluation? quoteFrom;
    String? quote;
    for (final e in ordered) {
      final q = e.categoryQuotes?[skill]?.trim();
      if (_usableTrainingLine(q)) {
        quoteFrom = e;
        quote = q;
        break;
      }
    }
    SessionEvaluation? suggestFrom;
    String? suggestion;
    final suggestSources = quoteFrom != null
        ? <SessionEvaluation>[
            quoteFrom,
            ...ordered.where((e) => !identical(e, quoteFrom)),
          ]
        : ordered;
    for (final e in suggestSources) {
      final s = e.categorySuggestions?[skill]?.trim();
      if (_usableTrainingLine(s)) {
        suggestFrom = e;
        suggestion = s;
        break;
      }
    }
    final base = quoteFrom ?? suggestFrom;
    if (base == null) return null;
    String? strength;
    for (final s in base.strengths) {
      final clean = s.trim();
      if (clean.isNotEmpty) {
        strength = clean;
        break;
      }
    }
    String? improvement;
    for (final s in base.areasForImprovement) {
      final clean = s.trim();
      if (clean.isNotEmpty) {
        improvement = clean;
        break;
      }
    }
    final sector = base.sector.trim().isEmpty ? 'General' : base.sector.trim();
    return _SkillEvidence(
      quote: quote,
      suggestion: suggestion,
      score: SharedCompetencies.scoreOf(base, skill),
      strength: strength,
      improvement: improvement,
      sessionLabel: '${base.channel.toUpperCase()} session in $sector',
      at: base.evaluatedAt,
    );
  }

  int? _lessonConfidenceForSkill(String skill) {
    final cat = trainingData[skill];
    if (cat == null) return null;
    final values = <int>[
      for (final l in cat.lessons)
        if (l.confidenceRating != null) l.confidenceRating!,
    ];
    if (values.isEmpty) return null;
    values.sort();
    return values.first;
  }

  String _confidenceLabel(int value) {
    switch (value) {
      case 1:
        return 'Not yet';
      case 2:
        return 'With help';
      case 3:
        return 'Yes, alone';
      default:
        return 'No rating';
    }
  }

  Widget _biggestImproveCard(BuildContext context, ProgressEvidenceItem m) {
    final journey = m.deltaVsJourney;
    final useJourney = journey != null && journey >= 0.5;
    final from = useJourney ? (m.firstScore ?? m.previous) : m.previous;
    final delta = useJourney ? journey! : m.delta;
    final baseline = useJourney ? 'First to latest' : 'Previous to latest session';
    final sign = delta >= 0 ? '+' : '';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m.skill,
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Gap(4),
                Text(
                  '${from.toStringAsFixed(1)} → ${m.latest.toStringAsFixed(1)}  ·  $baseline',
                  style: TextStyle(
                    color: AppColors.textMuted(context),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$sign${delta.toStringAsFixed(1)}',
            style: TextStyle(
              color: AppColors.primaryText(),
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _readinessChip(
    BuildContext context,
    String title,
    String hint,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Gap(2),
          Text(
            hint,
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 10,
              fontWeight: FontWeight.w600,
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
    required Map<String, List<CategoryScorePoint>> categoryPoints,
    required List<SessionEvaluation> liveEvals,
    required List<PlayedSession> sessions,
    required List<CategoryScorePoint> sessionPoints,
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
              return _progressVerdictCard(
                context,
                narrative,
                categorySeries: categorySeries,
                sessionPoints: sessionPoints,
                liveEvals: liveEvals,
                sessions: sessions,
              );
            },
          ),
          const Gap(12),
          Row(
            children: [
              Expanded(
                child: _miniStat(
                  context,
                  'Best average',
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
                  'Lowest average',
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
              categoryPoints: categoryPoints,
              colorFor: stageColor,
              subtitle:
                  'List score is your average across all sessions. Expand a skill to compare each practice session over time, with dates.',
              seriesLabel: 'Session scores',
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
                empty: 'Strength notes appear after scored simulation sessions.',
              );
              final focus = _focusListCard(
                context: context,
                title: 'Coach notes to refine',
                icon: Icons.edit_note_rounded,
                accent: AppColors.warningText(),
                items: improvements,
                empty: 'Coach notes appear after scored simulation sessions.',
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

  Widget _rubricExplainerCard(BuildContext context, {bool asBody = false}) {
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!asBody) ...[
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
        ],
        Text(
          'Each skill starts at 10. The evaluator deducts only for observed gaps in the transcript, audio, or telemetry. Overall is the average of the 10 shared skills. Pass practice mark is 7.0. Excellent is 8.5 and above. In General analysis, a change like +0.5 means the latest session score for that skill minus the previous session score for the same skill (for example 7.7 − 7.2 = +0.5). The list average is overall practice level across all sessions.',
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
          'Expand skill rows in Rubric breakdown for criteria and deductions. Open a session report for per-customer evidence quotes, suggested stronger lines, and CSAT/AHT detail.',
          style: TextStyle(
            color: AppColors.textMuted(context),
            fontSize: 11,
            height: 1.35,
          ),
        ),
      ],
    );
    if (asBody) return body;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: body,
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

  Widget _progressMeaningCard(
    BuildContext context, {
    required List<_SkillBoardRow> board,
    required List<ProgressEvidenceItem> movers,
    required String focus,
    required int strongCount,
    required int totalSkills,
    required double passBar,
  }) {
    final practiced = board.where((r) => r.displayScore != null).toList();
    practiced.sort((a, b) => b.displayScore!.compareTo(a.displayScore!));
    final best = practiced.isEmpty ? null : practiced.first;
    final weak = practiced.isEmpty ? null : practiced.last;
    final mover = movers.isEmpty ? null : movers.first;
    final String improved;
    if (mover == null) {
      improved = 'No clear gain yet. One more scored session will show a trend.';
    } else {
      final raw = mover.deltaVsJourney ?? mover.delta;
      final sign = raw >= 0 ? '+' : '';
      improved =
          '${mover.skill} moved ${sign}${raw.toStringAsFixed(1)} points since the baseline.';
    }
    final String practice;
    if (focus.isNotEmpty) {
      practice =
          'Open Mini Training for $focus, then try one Scenario case on the same skill.';
    } else if (strongCount >= totalSkills) {
      practice =
          'Rotate sectors and mix chat with voice so the strong level holds.';
    } else {
      practice =
          'Keep the pass level steady, then push more skills to Strong.';
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
              Icon(
                Icons.insights_outlined,
                size: 18,
                color: AppColors.secondaryText(),
              ),
              const Gap(8),
              Text(
                'What your progress means',
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Gap(10),
          _meaningRow(
            context,
            icon: Icons.check_circle_outline_rounded,
            color: AppColors.primaryText(),
            title: 'Doing well',
            body: best == null
                ? 'No scored skill yet. Finish one session to start.'
                : '${best.skill} at ${best.displayScore!.toStringAsFixed(1)} on average.',
          ),
          const Gap(8),
          _meaningRow(
            context,
            icon: Icons.trending_up_rounded,
            color: AppColors.secondaryText(),
            title: 'Improved',
            body: improved,
          ),
          const Gap(8),
          _meaningRow(
            context,
            icon: Icons.warning_amber_rounded,
            color: AppColors.warningText(),
            title: 'Needs attention',
            body: weak == null
                ? 'No scored skill yet.'
                : weak.displayScore! >= passBar
                    ? 'No skill is below the ${passBar.toStringAsFixed(1)} pass mark on average.'
                    : '${weak.skill} at ${weak.displayScore!.toStringAsFixed(1)} on average, below the ${passBar.toStringAsFixed(1)} pass mark.',
          ),
          const Gap(8),
          _meaningRow(
            context,
            icon: Icons.play_circle_outline_rounded,
            color: AppColors.textPrimary(context),
            title: 'Practice next',
            body: practice,
          ),
          const Gap(10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MiniTraining()),
                  );
                },
                icon: const Icon(Icons.school_outlined, size: 16),
                label: const Text('Open Mini Training'),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const ScenarioPracticeScreen(stageName: 'Chat'),
                    ),
                  );
                },
                icon: const Icon(Icons.forum_outlined, size: 16),
                label: const Text('Open Scenario Practice'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _meaningRow(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String body,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 15, color: color),
        ),
        const Gap(8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                color: AppColors.textSecondary(context),
                fontSize: 12,
                height: 1.35,
              ),
              children: [
                TextSpan(
                  text: '$title: ',
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(text: body),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _milestonesCard(
    BuildContext context, {
    required List<_MilestoneItem> milestones,
  }) {
    final reached = milestones.where((m) => m.done).length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
              Icon(
                Icons.flag_outlined,
                size: 18,
                color: AppColors.secondaryText(),
              ),
              const Gap(8),
              Expanded(
                child: Text(
                  'Your milestones',
                  style: TextStyle(
                    color: AppColors.textPrimary(context),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '$reached of ${milestones.length} reached',
                style: TextStyle(
                  color: AppColors.secondaryText(),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Improvement you can see. Each line uses your stored practice scores only.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const Gap(10),
          for (var i = 0; i < milestones.length; i++) ...[
            if (i > 0) const Gap(8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    milestones[i].done
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 16,
                    color: milestones[i].done
                        ? AppColors.primaryText()
                        : AppColors.textMuted(context),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 12,
                        height: 1.35,
                      ),
                      children: [
                        TextSpan(
                          text: '${milestones[i].title}: ',
                          style: TextStyle(
                            color: AppColors.textPrimary(context),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(text: milestones[i].line),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
          const Gap(10),
          Text(
            'Practice progress only. Not a TESDA grade or workplace certification.',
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




Color _sectorAccentColor(String sector, BuildContext context) {
  final key = sector.trim().toLowerCase();
  if (key.contains('finance')) return const Color(0xFF2F6FED);
  if (key.contains('telco') || key.contains('telecom')) {
    return const Color(0xFF0F9F6E);
  }
  if (key.contains('tech')) return const Color(0xFF7C5CFF);
  if (key.contains('health')) return const Color(0xFFE11D48);
  if (key.contains('travel')) return const Color(0xFFD97706);
  if (key.contains('retail')) return const Color(0xFF0891B2);
  // Stable fallback from name
  final palette = <Color>[
    const Color(0xFF2F6FED),
    const Color(0xFF0F9F6E),
    const Color(0xFF7C5CFF),
    const Color(0xFFD97706),
    const Color(0xFF0891B2),
    const Color(0xFFDB2777),
  ];
  return palette[key.hashCode.abs() % palette.length];
}

String _sectorShortName(String sector) {
  final s = sector.trim();
  if (s.isEmpty) return 'Gen';
  final lower = s.toLowerCase();
  if (lower.contains('finance')) return 'Fin';
  if (lower.contains('tech')) return 'Tech';
  if (lower.contains('telco') || lower.contains('telecom')) return 'Tel';
  if (lower.contains('health')) return 'Hlth';
  if (lower.contains('travel')) return 'Trvl';
  if (lower.contains('retail')) return 'Rtl';
  if (s.length <= 5) return s;
  return s.substring(0, 4);
}

String _journeyShortDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${months[d.month - 1]} ${d.day}';
}

String _sessionPointTooltip(
  CategoryScorePoint point,
  String Function(DateTime) shortDate, {
  bool tappable = false,
}) {
  final sector = point.sector.isEmpty ? 'General' : point.sector;
  final sn = point.sessionNumber > 0 ? 'Session ${point.sessionNumber}' : 'Session';
  final base =
      '$sn · $sector · Score ${point.score.toStringAsFixed(1)} · ${shortDate(point.at)}';
  return tappable ? '$base · Click to open the report' : base;
}

enum _SessionChartStyle { columns, line }

class _SessionHistoryChart extends StatefulWidget {
  final List<CategoryScorePoint> points;
  final Color Function(double score) colorFor;
  final String Function(DateTime d) shortDate;
  final _SessionChartStyle style;
  final void Function(int index)? onPointTap;

  const _SessionHistoryChart({
    required this.points,
    required this.colorFor,
    required this.shortDate,
    this.style = _SessionChartStyle.columns,
    this.onPointTap,
  });

  @override
  State<_SessionHistoryChart> createState() => _SessionHistoryChartState();
}

class _SessionHistoryChartState extends State<_SessionHistoryChart> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToLatest());
  }

  @override
  void didUpdateWidget(covariant _SessionHistoryChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.points.length != widget.points.length ||
        oldWidget.style != widget.style) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToLatest());
    }
  }

  void _jumpToLatest() {
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    if (max > 0) {
      _controller.jumpTo(max);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const double _slotWidth = 58;
  static const double _plotHeight = 96;
  static const double _topLabel = 18;
  static const double _dateH = 30;
  static const double _gap = 4;
  static const double _yAxisW = 28;

  @override
  Widget build(BuildContext context) {
    final points = widget.points;
    if (points.isEmpty) {
      return const SizedBox.shrink();
    }
    final isLine = widget.style == _SessionChartStyle.line;
    final chartWidth = points.length * _slotWidth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isLine) _yAxis(context),
              Expanded(
                child: ListView(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  primary: false,
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  children: [
                    SizedBox(
                      width: chartWidth,
                      child: isLine
                          ? _buildLineChart(context, points, chartWidth)
                          : _buildColumnChart(context, points),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Gap(6),
        Padding(
          padding: EdgeInsets.only(left: isLine ? _yAxisW : 0),
          child: _ChartScrollTrack(controller: _controller),
        ),
        const Gap(6),
        _SessionChartLegend(colorFor: widget.colorFor),
        const Gap(2),
        Text(
          'Dashed lines: ${SharedCompetencies.passBar.toStringAsFixed(1)} pass mark and ${SharedCompetencies.strongBar.toStringAsFixed(1)} strong mark. Thin blue line: average of the latest 5 points, so one weak session does not swing it.',
          style: TextStyle(
            color: AppColors.textMuted(context),
            fontSize: 9,
            height: 1.3,
          ),
        ),
      ],
    );
  }

  Widget _yAxis(BuildContext context) {
    final labels = <(double, String)>[
      (10, '10'),
      (8.5, '8.5'),
      (7, '7'),
      (5, '5'),
      (0, '0'),
    ];
    final plotTop = _topLabel + _gap;
    return SizedBox(
      width: _yAxisW,
      child: Stack(
        children: [
          for (final entry in labels)
            Positioned(
              top: plotTop +
                  _plotHeight * (1 - entry.$1 / 10.0) -
                  6,
              left: 0,
              right: 2,
              child: Text(
                entry.$2,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: entry.$1 == 7
                      ? AppColors.warningText()
                      : entry.$1 == 8.5
                          ? AppColors.secondaryText()
                          : AppColors.textMuted(context),
                  fontSize: 9,
                  fontWeight: entry.$1 == 7 || entry.$1 == 8.5
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildColumnChart(
    BuildContext context,
    List<CategoryScorePoint> points,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < points.length; i++)
          SizedBox(
            width: _slotWidth,
            child: MouseRegion(
              cursor: widget.onPointTap == null
                  ? SystemMouseCursors.basic
                  : SystemMouseCursors.click,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onPointTap == null
                    ? null
                    : () => widget.onPointTap!(i),
                child: Tooltip(
                  message: _sessionPointTooltip(
                    points[i],
                    widget.shortDate,
                    tappable: widget.onPointTap != null,
                  ),
                  waitDuration: const Duration(milliseconds: 250),
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    points[i].score.toStringAsFixed(1),
                    style: TextStyle(
                      color: widget.colorFor(points[i].score),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Gap(4),
                  Container(
                    width: 28,
                    height: (points[i].score / 10.0 * _plotHeight)
                        .clamp(6.0, _plotHeight),
                    decoration: BoxDecoration(
                      color: widget.colorFor(points[i].score)
                          .withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(4),
                      border: i == points.length - 1
                          ? Border.all(
                              color: AppColors.primaryText(), width: 1.6)
                          : null,
                    ),
                  ),
                  const Gap(4),
                  SizedBox(
                    height: _dateH,
                    child: Column(
                      children: [
                        Text(
                          points[i].sessionNumber > 0
                              ? 'S${points[i].sessionNumber}'
                              : widget.shortDate(points[i].at),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: i == points.length - 1
                                ? AppColors.primaryText()
                                : AppColors.textSecondary(context),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${_sectorShortName(points[i].sector)} · ${widget.shortDate(points[i].at)}',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _sectorAccentColor(points[i].sector, context),
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLineChart(
    BuildContext context,
    List<CategoryScorePoint> points,
    double chartWidth,
  ) {
    final scores = points.map((p) => p.score).toList();
    final minScore = scores.reduce((a, b) => a < b ? a : b);
    final maxScore = scores.reduce((a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: _topLabel + _gap + _plotHeight,
          width: chartWidth,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: _topLabel + _gap,
                height: _plotHeight,
                child: CustomPaint(
                  painter: _SessionLinePainter(
                    scores: scores,
                    slotWidth: _slotWidth,
                    colorFor: widget.colorFor,
                    passBar: SharedCompetencies.passBar,
                    passColor:
                        AppColors.warningText().withValues(alpha: 0.7),
                    strongBar: SharedCompetencies.strongBar,
                    strongColor:
                        AppColors.primaryText().withValues(alpha: 0.45),
                    rollingColor: AppColors.secondaryText(),
                    lineColor: AppColors.primaryText(),
                    gridColor: AppColors.border(context),
                    fillColor:
                        AppColors.primaryText().withValues(alpha: 0.10),
                  ),
                ),
              ),
              for (var i = 0; i < points.length; i++)
                Positioned(
                  left: i * _slotWidth,
                  width: _slotWidth,
                  top: 0,
                  bottom: 0,
                  child: MouseRegion(
                    cursor: widget.onPointTap == null
                        ? SystemMouseCursors.basic
                        : SystemMouseCursors.click,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onPointTap == null
                          ? null
                          : () => widget.onPointTap!(i),
                      child: Tooltip(
                        message: _sessionPointTooltip(
                          points[i],
                          widget.shortDate,
                          tappable: widget.onPointTap != null,
                        ),
                        waitDuration: const Duration(milliseconds: 250),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
              for (var i = 0; i < points.length; i++)
                if (i == points.length - 1 ||
                    points[i].score == minScore ||
                    points[i].score == maxScore ||
                    points.length <= 8)
                  Positioned(
                    left: i * _slotWidth,
                    width: _slotWidth,
                    top: () {
                      final y = _topLabel +
                          _gap +
                          _plotHeight *
                              (1 - (points[i].score / 10.0).clamp(0.0, 1.0));
                      return (y - 18)
                          .clamp(0.0, _topLabel + _gap + _plotHeight);
                    }(),
                    child: Text(
                      points[i].score.toStringAsFixed(1),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: widget.colorFor(points[i].score),
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
            ],
          ),
        ),
        const Gap(6),
        SizedBox(
          height: _dateH,
          width: chartWidth,
          child: Row(
            children: [
              for (var i = 0; i < points.length; i++)
                SizedBox(
                  width: _slotWidth,
                  child: Tooltip(
                    message: _sessionPointTooltip(points[i], widget.shortDate),
                    waitDuration: const Duration(milliseconds: 250),
                    child: Column(
                      children: [
                        Text(
                          points[i].sessionNumber > 0
                              ? 'S${points[i].sessionNumber}'
                              : widget.shortDate(points[i].at),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: i == points.length - 1
                                ? AppColors.primaryText()
                                : AppColors.textSecondary(context),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${_sectorShortName(points[i].sector)} · ${widget.shortDate(points[i].at)}',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _sectorAccentColor(points[i].sector, context),
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SessionLinePainter extends CustomPainter {
  final List<double> scores;
  final double slotWidth;
  final Color Function(double score) colorFor;
  final double passBar;
  final Color passColor;
  final double strongBar;
  final Color strongColor;
  final Color rollingColor;
  final Color lineColor;
  final Color gridColor;
  final Color fillColor;

  _SessionLinePainter({
    required this.scores,
    required this.slotWidth,
    required this.colorFor,
    required this.passBar,
    required this.passColor,
    required this.strongBar,
    required this.strongColor,
    required this.rollingColor,
    required this.lineColor,
    required this.gridColor,
    required this.fillColor,
  });

  Offset _pointAt(int i, Size size) {
    final xPos = i * slotWidth + slotWidth / 2;
    final yPos = size.height * (1 - (scores[i] / 10.0).clamp(0.0, 1.0));
    return Offset(xPos, yPos);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (scores.isEmpty) return;

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.55)
      ..strokeWidth = 1;
    for (final level in [0.0, 5.0, 10.0]) {
      final y = size.height * (1 - (level / 10.0).clamp(0.0, 1.0));
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final passY = size.height * (1 - (passBar / 10.0).clamp(0.0, 1.0));
    canvas.drawRect(
      Rect.fromLTRB(0, passY, size.width, size.height),
      Paint()..color = passColor.withValues(alpha: 0.08),
    );

    final passPaint = Paint()
      ..color = passColor
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    const dash = 5.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, passY),
        Offset((x + dash).clamp(0.0, size.width), passY),
        passPaint,
      );
      x += dash * 2;
    }

    final strongY = size.height * (1 - (strongBar / 10.0).clamp(0.0, 1.0));
    final strongPaint = Paint()
      ..color = strongColor
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke;
    var sx = 0.0;
    while (sx < size.width) {
      canvas.drawLine(
        Offset(sx, strongY),
        Offset((sx + 3).clamp(0.0, size.width), strongY),
        strongPaint,
      );
      sx += dash * 2;
    }

    if (scores.length >= 2) {
      final path = Path()..moveTo(_pointAt(0, size).dx, _pointAt(0, size).dy);
      for (var i = 1; i < scores.length; i++) {
        path.lineTo(_pointAt(i, size).dx, _pointAt(i, size).dy);
      }
      final fill = Path.from(path)
        ..lineTo(_pointAt(scores.length - 1, size).dx, size.height)
        ..lineTo(_pointAt(0, size).dx, size.height)
        ..close();
      canvas.drawPath(fill, Paint()..color = fillColor);
      canvas.drawPath(
        path,
        Paint()
          ..color = lineColor.withValues(alpha: 0.85)
          ..strokeWidth = 2.4
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    if (scores.length >= 3) {
      final rolling = <double>[];
      for (var i = 0; i < scores.length; i++) {
        final start = i - 4 < 0 ? 0 : i - 4;
        final window = scores.sublist(start, i + 1);
        rolling.add(window.reduce((a, b) => a + b) / window.length);
      }
      final rollingPath = Path();
      for (var i = 0; i < rolling.length; i++) {
        final point = Offset(
          i * slotWidth + slotWidth / 2,
          size.height * (1 - (rolling[i] / 10.0).clamp(0.0, 1.0)),
        );
        if (i == 0) {
          rollingPath.moveTo(point.dx, point.dy);
        } else {
          rollingPath.lineTo(point.dx, point.dy);
        }
      }
      canvas.drawPath(
        rollingPath,
        Paint()
          ..color = rollingColor
          ..strokeWidth = 1.6
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    for (var i = 0; i < scores.length; i++) {
      final p = _pointAt(i, size);
      final fill = colorFor(scores[i]);
      final isLatest = i == scores.length - 1;
      canvas.drawCircle(
          p, isLatest ? 7 : 5.2, Paint()..color = const Color(0xFFFFFFFF));
      canvas.drawCircle(p, isLatest ? 5.5 : 4.0, Paint()..color = fill);
      if (isLatest) {
        canvas.drawCircle(
          p,
          7,
          Paint()
            ..color = lineColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SessionLinePainter oldDelegate) {
    return oldDelegate.scores != scores ||
        oldDelegate.slotWidth != slotWidth ||
        oldDelegate.passBar != passBar ||
        oldDelegate.strongBar != strongBar ||
        oldDelegate.rollingColor != rollingColor;
  }
}

class _SessionChartLegend extends StatelessWidget {
  final Color Function(double score) colorFor;

  const _SessionChartLegend({required this.colorFor});

  @override
  Widget build(BuildContext context) {
    final items = <(String, Color)>[
      ('Excellent 8.5+', colorFor(9.0)),
      ('Good 7.0 to 8.4', colorFor(7.5)),
      ('Developing 5.0 to 6.9', colorFor(6.0)),
      ('Needs work below 5', colorFor(4.0)),
    ];
    return Wrap(
      spacing: 12,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: item.$2,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Gap(4),
              Text(
                item.$1,
                style: TextStyle(
                  color: AppColors.textMuted(context),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
      ],
    );
  }
}


class _ChartScrollTrack extends StatelessWidget {
  final ScrollController controller;

  const _ChartScrollTrack({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 10,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (!controller.hasClients) {
            return const SizedBox.shrink();
          }
          final position = controller.position;
          final max = position.maxScrollExtent;
          if (max <= 0) {
            return const SizedBox.shrink();
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              final trackW = constraints.maxWidth;
              final view = position.viewportDimension;
              final content = max + view;
              final thumbW = (trackW * (view / content)).clamp(28.0, trackW);
              final t = (position.pixels / max).clamp(0.0, 1.0);
              final thumbLeft = (trackW - thumbW) * t;
              final trackColor = AppColors.border(context);
              final thumbColor = AppColors.textMuted(context);
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (details) {
                  final x = details.localPosition.dx;
                  final target = (x / trackW) * max;
                  controller.jumpTo(target.clamp(0.0, max));
                },
                onHorizontalDragUpdate: (details) {
                  final delta = details.delta.dx / trackW * max;
                  final next =
                      (controller.offset + delta).clamp(0.0, max);
                  controller.jumpTo(next);
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: trackColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: thumbLeft,
                      top: 2,
                      width: thumbW,
                      height: 6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: thumbColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _OverviewCollapsibleSection extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;
  final bool initiallyOpen;

  const _OverviewCollapsibleSection({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
    this.initiallyOpen = false,
  });

  @override
  State<_OverviewCollapsibleSection> createState() =>
      _OverviewCollapsibleSectionState();
}

class _OverviewCollapsibleSectionState extends State<_OverviewCollapsibleSection> {
  late bool _open;

  @override
  void initState() {
    super.initState();
    _open = widget.initiallyOpen;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              mouseCursor: SystemMouseCursors.click,
              borderRadius: BorderRadius.circular(14),
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
                  children: [
                    Icon(widget.icon, size: 18, color: AppColors.secondaryText()),
                    const Gap(8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              color: AppColors.textPrimary(context),
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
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
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: widget.child,
            ),
          ],
        ],
      ),
    );
  }
}

class _CollapsibleCategoryScores extends StatefulWidget {
  final List<MapEntry<String, double>> categories;
  final Map<String, List<CategoryScorePoint>> categoryPoints;
  final Color Function(double score) colorFor;
  final String subtitle;
  final String seriesLabel;
  final bool initiallyOpen;

  const _CollapsibleCategoryScores({
    required this.categories,
    required this.categoryPoints,
    required this.colorFor,
    required this.subtitle,
    this.seriesLabel = 'Session scores',
    this.initiallyOpen = false,
  });

  @override
  State<_CollapsibleCategoryScores> createState() =>
      _CollapsibleCategoryScoresState();
}

class _CollapsibleCategoryScoresState extends State<_CollapsibleCategoryScores> {
  late bool _open;
  String? _expandedLabel;
  /// 0 best→worst, 1 worst→best, 2 Mini Training order
  int _sortMode = 0;
  bool _showMath = false;
  /// 0 columns, 1 line
  int _chartStyle = 0;
  /// Empty set = all sectors
  final Set<String> _selectedSectors = {};

  @override
  void initState() {
    super.initState();
    _open = widget.initiallyOpen;
  }

  List<MapEntry<String, double>> _sortedCategories() {
    final list = List<MapEntry<String, double>>.from(widget.categories);
    if (_sortMode == 0) {
      list.sort((a, b) => b.value.compareTo(a.value));
    } else if (_sortMode == 1) {
      list.sort((a, b) => a.value.compareTo(b.value));
    } else {
      final order = {
        for (var i = 0; i < SharedCompetencies.labels.length; i++)
          SharedCompetencies.labels[i]: i,
      };
      list.sort((a, b) {
        final ai = order[a.key] ?? 999;
        final bi = order[b.key] ?? 999;
        return ai.compareTo(bi);
      });
    }
    return list;
  }

  String _sortLabel() {
    switch (_sortMode) {
      case 1:
        return 'Worst to best';
      case 2:
        return 'Mini Training order';
      default:
        return 'Best to worst';
    }
  }

  String _shortDate(DateTime d) {
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return '$mm/$dd';
  }

  List<String> _availableSectors() {
    final found = <String>{};
    for (final points in widget.categoryPoints.values) {
      for (final p in points) {
        if (p.sector.isNotEmpty) found.add(p.sector);
      }
    }
    final list = found.toList()..sort();
    return list;
  }

  List<CategoryScorePoint> _filteredPoints(List<CategoryScorePoint> points) {
    if (_selectedSectors.isEmpty) return points;
    return points
        .where((p) => _selectedSectors.contains(p.sector))
        .toList();
  }

  void _toggleSector(String sector) {
    setState(() {
      if (_selectedSectors.contains(sector)) {
        _selectedSectors.remove(sector);
      } else {
        _selectedSectors.add(sector);
      }
      final all = _availableSectors();
      if (_selectedSectors.length == all.length) {
        _selectedSectors.clear();
      }
    });
  }

  Widget _skillRowFor(
    BuildContext context, {
    required String label,
    required double fallbackAverage,
    required List<CategoryScorePoint> allPoints,
  }) {
    final filtered = _filteredPoints(allPoints);
    final avg = filtered.isEmpty
        ? fallbackAverage
        : filtered.map((p) => p.score).reduce((a, b) => a + b) / filtered.length;
    return _categoryExpandableRow(
      context,
      label: label,
      averageScore: avg,
      color: widget.colorFor(avg),
      points: filtered,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sorted = _sortedCategories();
    final count = sorted.length;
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
                  Row(
                    children: [
                      Text(
                        'Sort',
                        style: TextStyle(
                          color: AppColors.textMuted(context),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Gap(8),
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final mode in [
                              (0, 'Best to worst'),
                              (1, 'Worst to best'),
                              (2, 'Mini Training order'),
                            ])
                              _sortChip(
                                context,
                                label: mode.$2,
                                selected: _sortMode == mode.$1,
                                onTap: () =>
                                    setState(() => _sortMode = mode.$1),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Gap(6),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Showing ${_sortLabel()}. List value = average across sessions. Change chip = latest session minus previous session for that skill.',
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 10,
                        height: 1.3,
                      ),
                    ),
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Text(
                        'Chart',
                        style: TextStyle(
                          color: AppColors.textMuted(context),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Gap(8),
                      _sortChip(
                        context,
                        label: 'Columns',
                        selected: _chartStyle == 0,
                        onTap: () => setState(() => _chartStyle = 0),
                      ),
                      const Gap(6),
                      _sortChip(
                        context,
                        label: 'Line',
                        selected: _chartStyle == 1,
                        onTap: () => setState(() => _chartStyle = 1),
                      ),
                    ],
                  ),
                  const Gap(10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sectors',
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Gap(6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _sortChip(
                        context,
                        label: 'All sectors',
                        selected: _selectedSectors.isEmpty,
                        onTap: () => setState(() => _selectedSectors.clear()),
                      ),
                      for (final sector in _availableSectors())
                        _sortChip(
                          context,
                          label: sector,
                          selected: _selectedSectors.contains(sector),
                          onTap: () => _toggleSector(sector),
                        ),
                    ],
                  ),
                  if (_selectedSectors.isNotEmpty) ...[
                    const Gap(6),
                    Text(
                      "Showing only: ${_selectedSectors.join(', ')}. Averages, trends, and charts all use this sector filter.",
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 10,
                        height: 1.3,
                      ),
                    ),
                  ],
                  const Gap(10),
                  for (var i = 0; i < sorted.length; i++) ...[
                    if (i > 0) const Gap(8),
                    _skillRowFor(
                      context,
                      label: sorted[i].key,
                      fallbackAverage: sorted[i].value,
                      allPoints:
                          widget.categoryPoints[sorted[i].key] ?? const [],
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

  Widget _sortChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: selected
          ? AppColors.completeTint(context)
          : AppColors.listBase(context),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: selected
                  ? AppColors.secondaryText()
                  : AppColors.textSecondary(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryExpandableRow(
    BuildContext context, {
    required String label,
    required double averageScore,
    required Color color,
    required List<CategoryScorePoint> points,
  }) {
    final expanded = _expandedLabel == label;
    final series = points.map((p) => p.score).toList();
    final insight = CategoryTrendInsight.fromSeries(
      series,
      passBar: SharedCompetencies.passBar,
    );
    final latest = series.isEmpty ? averageScore : series.last;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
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
          Material(
            color: Colors.transparent,
            child: InkWell(
              mouseCursor: SystemMouseCursors.click,
              borderRadius: BorderRadius.circular(8),
              onTap: () => setState(() {
                _expandedLabel = expanded ? null : label;
              }),
              child: Row(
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Avg ${averageScore.toStringAsFixed(1)}',
                        style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (series.isNotEmpty)
                        Text(
                          'Latest ${latest.toStringAsFixed(1)}',
                          style: TextStyle(
                            color: AppColors.textMuted(context),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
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
            ),
          ),
              const Gap(5),
              ScoreScaleBar(
                score: averageScore,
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
                if (points.length >= 2) ...[
                  const Gap(8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.listBase(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border(context)),
                    ),
                    child: Text(
                      'Same skill, two sessions: '
                      'latest ${latest.toStringAsFixed(1)} '
                      '(S${points.last.sessionNumber > 0 ? points.last.sessionNumber : '?'} · ${points.last.sector.isEmpty ? 'General' : points.last.sector}) '
                      'on ${_shortDate(points.last.at)} versus previous ${points[points.length - 2].score.toStringAsFixed(1)} '
                      '(S${points[points.length - 2].sessionNumber > 0 ? points[points.length - 2].sessionNumber : '?'} · ${points[points.length - 2].sector.isEmpty ? 'General' : points[points.length - 2].sector}) '
                      'on ${_shortDate(points[points.length - 2].at)}'
                      '${insight.vsPrevious == null ? '.' : '. Change ${_signed(insight.vsPrevious!)}.'}',
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
                const Gap(10),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    onTap: () => setState(() => _showMath = !_showMath),
                    child: Row(
                      children: [
                        Text(
                          _showMath
                              ? 'Hide calculation details'
                              : 'Show calculation details',
                          style: TextStyle(
                            color: AppColors.primaryText(),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(
                          _showMath
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          size: 18,
                          color: AppColors.primaryText(),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_showMath) ...[
                  const Gap(6),
                  Text(
                    'Change uses consecutive session scores for this skill only. Positive means higher than the previous session for the same skill.',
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
                      title: 'Latest vs previous session (same skill)',
                      result: _signed(insight.vsPrevious!),
                      formula: insight.vsPreviousExplain!,
                      color: _deltaColor(context, insight.vsPrevious!),
                    ),
                  if (insight.vsLast3Explain != null) ...[
                    const Gap(6),
                    _formulaRow(
                      context,
                      title: 'Latest vs average of up to 3 earlier scores',
                      result: _signed(insight.vsLast3!),
                      formula: insight.vsLast3Explain!,
                      color: _deltaColor(context, insight.vsLast3!),
                    ),
                  ],
                  if (insight.vsPassExplain != null) ...[
                    const Gap(6),
                    _formulaRow(
                      context,
                      title:
                          'Latest vs the ${SharedCompetencies.passBar.toStringAsFixed(1)} pass mark',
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
                      title: 'Latest vs your personal best for this skill',
                      result: _signed(insight.vsBest!),
                      formula: insight.vsBestExplain!,
                      color: _deltaColor(context, insight.vsBest!),
                    ),
                  ],
                  if (insight.low != null && insight.high != null) ...[
                    const Gap(6),
                    _formulaRow(
                      context,
                      title: 'Score range on the chart',
                      result:
                          '${insight.low!.toStringAsFixed(1)} to ${insight.high!.toStringAsFixed(1)}',
                      formula:
                          'Lowest and highest session scores for this skill in the history below.',
                      color: AppColors.textMuted(context),
                    ),
                  ],
                ],
                if (points.isNotEmpty) ...[
                  const Gap(12),
                  Text(
                    _chartStyle == 0
                        ? '${widget.seriesLabel}: one column per practice session for this skill. Older left, newer right. Chart opens on the latest session. Dashed lines = ${SharedCompetencies.passBar.toStringAsFixed(1)} pass mark and ${SharedCompetencies.strongBar.toStringAsFixed(1)} strong mark.'
                        : '${widget.seriesLabel}: one point per practice session for this skill, connected as a line. Older left, newer right. Chart opens on the latest session. Dashed lines = ${SharedCompetencies.passBar.toStringAsFixed(1)} pass mark and ${SharedCompetencies.strongBar.toStringAsFixed(1)} strong mark.',
                    style: TextStyle(
                      color: AppColors.textMuted(context),
                      fontSize: 11,
                      height: 1.3,
                    ),
                  ),
                  const Gap(6),
                  Row(
                    children: [
                      Text(
                        'Oldest',
                        style: TextStyle(
                          color: AppColors.textMuted(context),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      if (points.length > 6)
                        Text(
                          'Drag or scroll sideways',
                          style: TextStyle(
                            color: AppColors.primaryText(),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      if (points.length > 6) const Spacer(),
                      Text(
                        'Latest',
                        style: TextStyle(
                          color: AppColors.textMuted(context),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  SizedBox(
                    height: 272,
                    child: _SessionHistoryChart(
                      points: points,
                      colorFor: widget.colorFor,
                      shortDate: _shortDate,
                      style: _chartStyle == 0
                          ? _SessionChartStyle.columns
                          : _SessionChartStyle.line,
                    ),
                  ),
                  if (points.length > 6) ...[
                    const Gap(4),
                    Text(
                      '${points.length} sessions in history. Each point shows session number (S#) and sector. Hover a point for full details. The thin line is the average of the latest 5 points. Chart starts at the latest session on the right.',
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 10,
                        height: 1.3,
                      ),
                    ),
                  ],
                ] else ...[
                  const Gap(8),
                  Text(
                    'No scored history for this skill yet.',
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
    );
  }

  Widget _scoreBarColumn(
    BuildContext context,
    CategoryScorePoint point, {
    required bool isLatest,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          point.score.toStringAsFixed(1),
          style: TextStyle(
            color: widget.colorFor(point.score),
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Gap(4),
        Container(
          width: 28,
          height: (point.score / 10.0 * 72).clamp(6.0, 72.0),
          decoration: BoxDecoration(
            color: widget.colorFor(point.score).withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(4),
            border: isLatest
                ? Border.all(color: AppColors.primaryText(), width: 1.4)
                : null,
          ),
        ),
        const Gap(6),
        SizedBox(
          height: 16,
          child: Text(
            _shortDate(point.at),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isLatest
                  ? AppColors.primaryText()
                  : AppColors.textMuted(context),
              fontSize: 10,
              fontWeight: isLatest ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ],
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

class _SkillEvidence {
  final String? quote;
  final String? suggestion;
  final double? score;
  final String? strength;
  final String? improvement;
  final String sessionLabel;
  final DateTime? at;

  const _SkillEvidence({
    required this.quote,
    required this.suggestion,
    this.score,
    required this.strength,
    required this.improvement,
    required this.sessionLabel,
    required this.at,
  });
}

const List<String> _blockedLineWords = [
  'fuck',
  'fucking',
  'shit',
  'bitch',
  'asshole',
  'bastard',
  'fck',
  'fcking',
  'fking',
  'wtf',
];

bool _usableTrainingLine(String? text) {
  if (text == null) return false;
  final line = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (line.isEmpty || line.toUpperCase() == 'N/A') return false;
  if (line.toLowerCase().contains('full marks')) return false;
  final words = line.split(' ').where((w) => w.isNotEmpty).toList();
  if (words.length < 5) return false;
  if (words.map((w) => w.toLowerCase()).toSet().length < 4) return false;
  final letters = line.replaceAll(RegExp(r'[^A-Za-z]'), '');
  if (letters.length < 18) return false;
  final caps = line.replaceAll(RegExp(r'[^A-Z]'), '');
  if (caps.length > letters.length * 0.6) return false;
  if (RegExp(r'(.)\1{3,}').hasMatch(line)) return false;
  if ('!'.allMatches(line).length >= 2) return false;
  for (final word in _blockedLineWords) {
    if (RegExp('\\b$word\\b', caseSensitive: false).hasMatch(line)) {
      return false;
    }
  }
  return true;
}

const Map<String, String> _skillWhy = {
  'Opening Spiel':
      'A clear start shows the customer they reached the right place.',
  'Positive Scripting':
      'Good wording of limits keeps the customer calm and the call moving.',
  'Empathy': 'Customers accept a fix sooner when they feel understood.',
  'Active Listening':
      'Repeating key facts prevents wrong fixes and repeat calls.',
  'Problem Identification':
      'Finding the real cause stops wasted steps and callbacks.',
  'Solution Delivery':
      'Clear steps and a final check give the customer confidence.',
  'Communication Clarity':
      'Short plain sentences are easy to follow under stress.',
  'Tone': 'A calm warm voice lowers tension, even when the answer is no.',
  'Sector Knowledge': 'Correct facts prevent wrong promises.',
  'Closing Spiel':
      'A clear end confirms the next step and leaves a good impression.',
};

class _SkillEvidenceCard extends StatefulWidget {
  final String skill;
  final Color color;
  final _SkillEvidence? evidence;
  final bool strong;
  final bool strongSkill;
  final String? fallbackModelLine;
  final String? gapLine;
  final String changeText;
  final List<double> series;

  const _SkillEvidenceCard({
    required this.skill,
    required this.color,
    required this.evidence,
    required this.strong,
    this.strongSkill = false,
    required this.fallbackModelLine,
    required this.gapLine,
    required this.changeText,
    required this.series,
  });

  @override
  State<_SkillEvidenceCard> createState() => _SkillEvidenceCardState();
}

class _SkillEvidenceCardState extends State<_SkillEvidenceCard> {
  bool _open = false;

  Widget _label(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.textMuted(context),
        fontSize: 10,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _detailLine(
    BuildContext context,
    String title,
    String body,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          style: TextStyle(
            color: AppColors.textSecondary(context),
            fontSize: 11,
            height: 1.35,
          ),
          children: [
            TextSpan(
              text: '$title: ',
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(text: body),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ev = widget.evidence;
    final dim = ScoringTransparency.byLabel(widget.skill);
    final quote = ev?.quote;
    final hiddenSuggestion = widget.strongSkill ? ev?.suggestion : null;
    final suggestion = widget.strongSkill ? null : ev?.suggestion;
    final model = widget.fallbackModelLine;
    final hasModel = model != null && model.trim().isNotEmpty;
    final why = _skillWhy[widget.skill] ??
        'This skill appears in every scored practice session.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (quote != null) ...[
          _label(
            context,
            widget.strongSkill && widget.strong
                ? 'Your strong line'
                : 'Your recent line',
          ),
          const Gap(2),
          Text(
            '"$quote"',
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
              height: 1.35,
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        if (suggestion != null) ...[
          if (quote != null) const Gap(6),
          _label(context, 'AI suggested line'),
          const Gap(2),
          Text(
            '"$suggestion"',
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
              height: 1.35,
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        if (hiddenSuggestion != null) ...[
          if (quote != null) const Gap(6),
          Text(
            'This skill is at the strong mark, so no hint line is shown.',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
        if (suggestion == null && hiddenSuggestion == null && hasModel) ...[
          if (quote != null) const Gap(6),
          _label(context, 'Model line'),
          const Gap(2),
          Text(
            model,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
              height: 1.35,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (ev != null && ev.at != null) ...[
          const Gap(4),
          Text(
            '${ev.sessionLabel} · ${_journeyShortDate(ev.at!)}${ev.score == null ? '' : ' · ${ev.score!.toStringAsFixed(1)} for this skill'}',
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const Gap(2),
        InkWell(
          onTap: () => setState(() => _open = !_open),
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _open ? 'Hide evidence' : 'Show evidence',
                  style: TextStyle(
                    color: AppColors.primaryText(),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(2),
                Icon(
                  _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 16,
                  color: AppColors.primaryText(),
                ),
              ],
            ),
          ),
        ),
        if (_open) ...[
          const Gap(6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            decoration: BoxDecoration(
              color: AppColors.scaffold(context),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (dim != null)
                  _detailLine(
                    context,
                    'Criterion',
                    '${dim.label} (${dim.key})',
                  ),
                _detailLine(
                  context,
                  'Strength in this session',
                  ev?.strength ?? 'Not available for this session.',
                ),
                _detailLine(
                  context,
                  'Improvement in this session',
                  ev?.improvement ?? 'Not available for this session.',
                ),
                _detailLine(context, 'Why it matters', why),
                if (widget.gapLine != null &&
                    widget.gapLine!.trim().isNotEmpty)
                  _detailLine(context, 'What to watch', widget.gapLine!),
              ],
            ),
          ),
          if (widget.changeText.isNotEmpty) ...[
            const Gap(6),
            Text(
              widget.changeText,
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const Gap(8),
          _label(context, 'Skill history'),
          const Gap(4),
          if (widget.series.length >= 2)
            _SessionLineChart(
              values: widget.series,
              accent: widget.color,
            )
          else
            Text(
              'One more scored session will show the trend for this skill.',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontSize: 11,
                height: 1.35,
              ),
            ),
          const Gap(8),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MiniTraining()),
              );
            },
            icon: const Icon(Icons.school_outlined, size: 16),
            label: const Text('Practise this skill in Mini Training'),
          ),
          const Gap(4),
          Text(
            'AI suggestions are practice hints, not TESDA assessment results.',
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


class _MilestoneItem {
  final String title;
  final bool done;
  final String line;

  const _MilestoneItem({
    required this.title,
    required this.done,
    required this.line,
  });
}


class _SkillBoardRow {
  final String skill;
  final double? latest;
  final double? average;
  final int sessions;
  final String level;
  final String plain;
  final Color color;
  final ProgressEvidenceItem? evidence;
  final String trend;

  const _SkillBoardRow({
    required this.skill,
    required this.latest,
    this.average,
    this.sessions = 0,
    required this.level,
    required this.plain,
    required this.color,
    this.evidence,
    this.trend = '',
  });

  double? get displayScore => average ?? latest;
}


class _SessionLineChart extends StatefulWidget {
  final List<double> values;
  final Color accent;

  const _SessionLineChart({
    required this.values,
    required this.accent,
  });

  @override
  State<_SessionLineChart> createState() => _SessionLineChartState();
}

class _SessionLineChartState extends State<_SessionLineChart> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpLatest());
  }

  @override
  void didUpdateWidget(covariant _SessionLineChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.values.length != widget.values.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _jumpLatest());
    }
  }

  void _jumpLatest() {
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    if (max > 0) {
      _controller.jumpTo(max);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final values = widget.values;
    if (values.isEmpty) return const SizedBox.shrink();

    const pointW = 56.0;
    final chartW = (values.length * pointW).clamp(pointW * 4, 100000.0);
    final minV = values.reduce((a, b) => a < b ? a : b);
    final maxV = values.reduce((a, b) => a > b ? a : b);
    final lo = (minV - 0.5).clamp(0.0, 9.0);
    final hi = (maxV + 0.5).clamp(1.0, 10.0);
    final span = (hi - lo).clamp(1.0, 10.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 110,
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      hi.toStringAsFixed(0),
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      lo.toStringAsFixed(0),
                      style: TextStyle(
                        color: AppColors.textMuted(context),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(4),
              Expanded(
                child: Scrollbar(
                  controller: _controller,
                  thumbVisibility: values.length > 8,
                  child: SingleChildScrollView(
                    controller: _controller,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: chartW,
                      height: 110,
                      child: CustomPaint(
                        painter: _JourneySessionLinePainter(
                          values: values,
                          accent: widget.accent,
                          lo: lo,
                          span: span,
                          gridColor: AppColors.border(context),
                          labelColor: AppColors.textMuted(context),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(4),
        Text(
          values.length > 8
              ? 'Scroll sideways to see earlier sessions. Chart opens on the latest session.'
              : 'Dots are session averages from first practice to latest.',
          style: TextStyle(
            color: AppColors.textMuted(context),
            fontSize: 11,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _JourneySessionLinePainter extends CustomPainter {
  final List<double> values;
  final Color accent;
  final double lo;
  final double span;
  final Color gridColor;
  final Color labelColor;

  _JourneySessionLinePainter({
    required this.values,
    required this.accent,
    required this.lo,
    required this.span,
    required this.gridColor,
    required this.labelColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final n = values.length;
    final plotTop = 18.0;
    final plotBottom = size.height - 22.0;
    final plotH = (plotBottom - plotTop).clamp(20.0, size.height);
    final step = n == 1 ? size.width / 2 : size.width / (n - 1);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (var g = 0; g < 3; g++) {
      final y = plotTop + plotH * (g / 2);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final path = Path();
    final fill = Path();
    final points = <Offset>[];
    for (var i = 0; i < n; i++) {
      final x = n == 1 ? size.width / 2 : step * i;
      final t = ((values[i] - lo) / span).clamp(0.0, 1.0);
      final y = plotBottom - t * plotH;
      points.add(Offset(x, y));
      if (i == 0) {
        path.moveTo(x, y);
        fill.moveTo(x, plotBottom);
        fill.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fill.lineTo(x, y);
      }
    }
    fill.lineTo(points.last.dx, plotBottom);
    fill.close();

    canvas.drawPath(
      fill,
      Paint()
        ..color = accent.withValues(alpha: 0.12)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final tp = TextPainter(textDirection: TextDirection.ltr);
    for (var i = 0; i < n; i++) {
      final p = points[i];
      final isLatest = i == n - 1;
      canvas.drawCircle(
        p,
        isLatest ? 5.0 : 3.5,
        Paint()..color = accent.withValues(alpha: isLatest ? 1 : 0.75),
      );
      canvas.drawCircle(
        p,
        isLatest ? 2.2 : 1.5,
        Paint()..color = const Color(0xFFFFFFFF),
      );

      final label = isLatest
          ? 'Latest'
          : i == 0
              ? 'First'
              : '${i + 1}';
      tp.text = TextSpan(
        text: label,
        style: TextStyle(
          color: labelColor,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      );
      tp.layout();
      tp.paint(
        canvas,
        Offset(p.dx - tp.width / 2, size.height - tp.height),
      );

      if (isLatest || i == 0 || n <= 12) {
        tp.text = TextSpan(
          text: values[i].toStringAsFixed(1),
          style: TextStyle(
            color: accent,
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        );
        tp.layout();
        tp.paint(canvas, Offset(p.dx - tp.width / 2, p.dy - tp.height - 4));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _JourneySessionLinePainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.accent != accent ||
        oldDelegate.lo != lo ||
        oldDelegate.span != span;
  }
}
