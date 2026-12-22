import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:trainixprogram/components/class/live_training_session.dart';
import 'package:trainixprogram/models/session_score.dart';
import 'package:trainixprogram/models/training/element_tags.dart';
import 'package:trainixprogram/models/training/performance_criteria.dart';
import 'package:trainixprogram/models/training/training_categories.dart';
import 'package:trainixprogram/models/simulation_history.dart';
import 'package:trainixprogram/screens/page/profile.dart';
import 'package:trainixprogram/screens/session_report_screen.dart';
import 'package:trainixprogram/widgets/score_scale_bar.dart';
import 'package:trainixprogram/widgets/user_facing_messages.dart';

Color _scoreColor(double score) {
  if (score >= 8.5) return AppColors.primaryText();
  if (score >= 7) return AppColors.secondaryText();
  if (score >= 5) return AppColors.warningText();
  return AppColors.errorStrongText();
}

String _when(DateTime dt) {
  final now = DateTime.now();
  final diff = now.difference(dt);
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
}

String _shortDate(DateTime d) {
  return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';
}

String _attemptShortLabel(AssessmentAttempt a) {
  final date = _shortDate(a.at);
  var title = a.title.trim();
  if (title.isEmpty) title = 'Attempt';
  if (title.length > 26) title = '${title.substring(0, 25)}…';
  return '$title · $date';
}

List<String> _attemptLabels(List<AssessmentAttempt> attempts) {
  return [for (final a in attempts) _attemptShortLabel(a)];
}

List<DateTime> _attemptDates(List<AssessmentAttempt> attempts) {
  return [for (final a in attempts) a.at];
}

String? _lessonOrderLabel(AssessmentAttempt a) {
  final id = a.lessonId;
  if (id == null || id.isEmpty) return null;
  for (final entry in trainingData.entries) {
    for (final lesson in entry.value.lessons) {
      if (lesson.id == id) return 'Lesson ${lesson.order}';
    }
  }
  return null;
}

String _attemptSourceLabel(AssessmentAttempt a, {required bool includeCategory}) {
  final type = a.type.trim().toLowerCase();
  if (type == 'grand_final') return 'Grand Final';
  if (type == 'category_final' || type == 'final') {
    if (includeCategory && a.categoryName.trim().isNotEmpty) {
      return '${a.categoryName.trim()} · Category final';
    }
    return 'Category final';
  }
  final lesson = _lessonOrderLabel(a);
  if (includeCategory) {
    final cat = a.categoryName.trim();
    if (cat.isNotEmpty && lesson != null) return '$cat · $lesson';
    if (cat.isNotEmpty) return cat;
    if (lesson != null) return lesson;
  } else if (lesson != null) {
    return lesson;
  }
  final title = a.title.trim();
  if (title.isNotEmpty) {
    return title.length > 22 ? '${title.substring(0, 21)}…' : title;
  }
  return 'Attempt';
}

List<String> _attemptNotes(
  List<AssessmentAttempt> attempts, {
  required bool includeCategory,
}) {
  return [
    for (final a in attempts)
      _attemptSourceLabel(a, includeCategory: includeCategory),
  ];
}

List<String> _attemptDetails(
  List<AssessmentAttempt> attempts, {
  required bool includeCategory,
}) {
  return [
    for (final a in attempts)
      '${_shortDate(a.at)} · ${_attemptSourceLabel(a, includeCategory: includeCategory)} · ${a.scorePercent}%',
  ];
}

String _levelLabel(double score) {
  if (score >= 8.5) return 'Excellent';
  if (score >= 7) return 'Good';
  if (score >= 5) return 'Developing';
  return 'Needs work';
}

Widget _iconChip(
    BuildContext context, IconData icon, String label, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: color.withValues(alpha: 0.45)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const Gap(4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

Widget _emptyState({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String body,
}) {
  return Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.listBase(context),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.border(context),
                ),
              ),
              child: Icon(icon, size: 36, color: AppColors.textMuted(context)),
            ),
            const Gap(16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            const Gap(8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary(context),
                height: 1.45,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class LiveCoachingHistoryPanel extends StatefulWidget {
  const LiveCoachingHistoryPanel({super.key});

  @override
  State<LiveCoachingHistoryPanel> createState() =>
      _LiveCoachingHistoryPanelState();
}

class _LiveCoachingHistoryPanelState extends State<LiveCoachingHistoryPanel> {
  @override
  void initState() {
    super.initState();
    LiveSessionStore.instance.addListener(_onLive);
    LiveSessionStore.instance.loadFromRemote();
  }

  @override
  void dispose() {
    LiveSessionStore.instance.removeListener(_onLive);
    super.dispose();
  }

  void _onLive() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final liveEntries = LiveSessionStore.instance.historyForTrainee(
      ProfileData.displayName,
    );

    if (liveEntries.isEmpty) {
      return _emptyState(
        context: context,
        icon: Icons.groups_outlined,
        title: 'No live coaching yet',
        body:
            'When a trainer ends a room with you, the star rating, feedback, checklist, and notes appear here.',
      );
    }

    final rated = liveEntries.where((e) => e.rating != null).toList();
    final avgRating = rated.isEmpty
        ? null
        : rated.map((e) => e.rating!).reduce((a, b) => a + b) / rated.length;
    final followUps = liveEntries.where((e) => e.needsFollowUp).length;

    return _DashboardScroll(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.listBase(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primaryText().withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.groups_outlined,
                            size: 20,
                            color: AppColors.primaryText(),
                          ),
                          Gap(8),
                          Text(
                            'Live coaching history',
                            style: TextStyle(
                              color: AppColors.textPrimary(context),
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const Gap(6),
                      Text(
                        'One-on-one trainer rooms. Ratings use a 1-5 star scale from the trainer, not the 0-10 simulation score.',
                        style: TextStyle(
                          color: AppColors.textSecondary(context),
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                      const Gap(14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _summaryChip(
                            Icons.event_available_outlined,
                            'Sessions',
                            '${liveEntries.length}',
                            AppColors.primaryText(),
                          ),
                          _summaryChip(
                            Icons.star_rounded,
                            'Avg rating',
                            avgRating == null
                                ? '—'
                                : '${avgRating.toStringAsFixed(1)}/5',
                            AppColors.warningText(),
                          ),
                          _summaryChip(
                            Icons.flag_outlined,
                            'Follow-ups',
                            '$followUps',
                            AppColors.warningText(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Gap(14),
                ...liveEntries.map((e) => _LiveSessionCard(entry: e)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryChip(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const Gap(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textMuted(context),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LiveSessionCard extends StatelessWidget {
  final LiveTrainingHistoryEntry entry;

  const _LiveSessionCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final rating = entry.rating;
    final color = rating == null
        ? AppColors.textMuted(context)
        : _scoreColor(rating * 2.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(13),
                  bottomLeft: Radius.circular(13),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.roomName.isEmpty
                                    ? 'Live room'
                                    : entry.roomName,
                                style: TextStyle(
                                  color: AppColors.textPrimary(context),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const Gap(4),
                              Text(
                                'With ${entry.trainerName} · ${_when(entry.endedAt)}',
                                style: TextStyle(
                                  color: AppColors.textSecondary(context),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: List.generate(5, (i) {
                                final on = rating != null && rating > i;
                                return Icon(
                                  on
                                      ? Icons.star_rounded
                                      : Icons.star_outline_rounded,
                                  size: 16,
                                  color: on
                                      ? color
                                      : AppColors.borderStrong(context),
                                );
                              }),
                            ),
                            const Gap(4),
                            Text(
                              rating != null ? '$rating / 5' : 'No rating',
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _iconChip(
                          context,
                          Icons.tune_rounded,
                          entry.mode.name.toUpperCase(),
                          AppColors.primaryText(),
                        ),
                        if (entry.checklistTotal > 0)
                          _iconChip(
                            context,
                            Icons.checklist_rounded,
                            '${entry.checklistDone}/${entry.checklistTotal} checklist',
                            AppColors.secondaryText(),
                          ),
                        if (entry.noteCount > 0 ||
                            entry.notes.any((n) => n.body.trim().isNotEmpty))
                          _iconChip(
                            context,
                            Icons.sticky_note_2_outlined,
                            '${entry.noteCount > 0 ? entry.noteCount : entry.notes.where((n) => n.body.trim().isNotEmpty).length} notes',
                            AppColors.secondaryText(),
                          ),
                        if (entry.needsFollowUp)
                          _iconChip(
                            context,
                            Icons.flag_outlined,
                            'Follow-up',
                            AppColors.warningText(),
                          ),
                      ],
                    ),
                    if (entry.feedback.trim().isNotEmpty) ...[
                      const Gap(12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.listBase(context),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border(context)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.record_voice_over_outlined,
                                  size: 14,
                                  color: AppColors.textSecondary(context),
                                ),
                                Gap(6),
                                Text(
                                  'Trainer feedback',
                                  style: TextStyle(
                                    color: AppColors.textSecondary(context),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(6),
                            Text(
                              entry.feedback.trim(),
                              style: TextStyle(
                                color: AppColors.textSecondary(context),
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (entry.takeaway.trim().isNotEmpty) ...[
                      const Gap(10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.nextTint(context),
                          borderRadius: BorderRadius.circular(10),
                          border:
                              Border.all(color: AppColors.nextTint(context)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lightbulb_outline_rounded,
                              size: 16,
                              color: AppColors.primaryText(),
                            ),
                            const Gap(8),
                            Expanded(
                              child: Text(
                                entry.takeaway.trim(),
                                style: TextStyle(
                                  color: AppColors.primaryText(),
                                  fontSize: 12,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (entry.notes.any((n) => n.body.trim().isNotEmpty)) ...[
                      const Gap(10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.listBase(context),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border(context)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.sticky_note_2_outlined,
                                  size: 14,
                                  color: AppColors.secondaryText(),
                                ),
                                const Gap(6),
                                Text(
                                  'Trainer notes (${entry.notes.where((n) => n.body.trim().isNotEmpty).length})',
                                  style: TextStyle(
                                    color: AppColors.secondaryText(),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(8),
                            ...entry.notes
                                .where((n) => n.body.trim().isNotEmpty)
                                .map(
                                  (n) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          n.title.trim().isEmpty
                                              ? 'Note'
                                              : n.title.trim(),
                                          style: TextStyle(
                                            color: AppColors.textSecondary(
                                                context),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const Gap(2),
                                        Text(
                                          n.body.trim(),
                                          style: TextStyle(
                                            color: AppColors.textSecondary(
                                                context),
                                            fontSize: 12,
                                            height: 1.4,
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
                    if (entry.checklist.isNotEmpty) ...[
                      const Gap(8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: entry.checklist.take(6).map((item) {
                          final done = item.done;
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: done
                                  ? AppColors.primaryText()
                                      .withValues(alpha: 0.12)
                                  : AppColors.listBase(context),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: done
                                    ? AppColors.primaryText()
                                        .withValues(alpha: 0.45)
                                    : AppColors.border(context),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  done
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked,
                                  size: 12,
                                  color: done
                                      ? AppColors.primaryText()
                                      : AppColors.textMuted(context),
                                ),
                                const Gap(4),
                                Text(
                                  item.label,
                                  style: TextStyle(
                                    color: done
                                        ? AppColors.primaryText()
                                        : AppColors.textSecondary(context),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SimulationHistoryPanel extends StatelessWidget {
  const SimulationHistoryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SimulationHistoryProvider>(
      builder: (context, history, _) {
        final items =
            history.sessions.where((s) => !isDebugSession(s)).toList();
        final avg = items.isEmpty
            ? 0.0
            : items.map((s) => s.overallScore).reduce((a, b) => a + b) /
                items.length;
        final passCount = items.where((s) => s.overallScore >= 7).length;
        final best = items.isEmpty
            ? 0.0
            : items.map((s) => s.overallScore).reduce((a, b) => a > b ? a : b);

        if (items.isEmpty) {
          return _emptyState(
            context: context,
            icon: Icons.smart_toy_outlined,
            title: 'No simulation runs yet',
            body:
                'Completed Non-Voice and Voice practice sessions appear here with 0-10 scores. Debug runs are hidden.',
          );
        }

        final recent = items.take(12).toList().reversed.toList();
        final skillAverages = <String, double>{};
        final skillKeys = <String, double Function(SessionEvaluation)>{
          'Opening Spiel': (e) => e.openingSpielScore,
          'Empathy': (e) => e.empathyScore,
          'Active Listening': (e) => e.activeListeningScore,
          'Problem Identification': (e) => e.problemIdentificationScore,
          'Solution Delivery': (e) => e.solutionDeliveryScore,
          'Tone': (e) => e.toneScore,
          'Closing Spiel': (e) => e.closingSpielScore,
        };
        for (final entry in skillKeys.entries) {
          final vals = <double>[];
          for (final s in items) {
            for (final e in s.evaluations) {
              if (isDebugEvaluation(e)) continue;
              vals.add(entry.value(e));
            }
          }
          if (vals.isNotEmpty) {
            skillAverages[entry.key] =
                vals.reduce((a, b) => a + b) / vals.length;
          }
        }
        final weakSkills = skillAverages.entries.toList()
          ..sort((a, b) => a.value.compareTo(b.value));
        final topWeak = weakSkills.take(3).where((e) => e.value < 8.5).toList();

        return _DashboardScroll(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.listBase(context),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color:
                              AppColors.secondaryText().withValues(alpha: 0.35),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.smart_toy_outlined,
                                size: 20,
                                color: AppColors.secondaryText(),
                              ),
                              Gap(8),
                              Text(
                                'Simulation history',
                                style: TextStyle(
                                  color: AppColors.textPrimary(context),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const Gap(6),
                          Text(
                            'Real practice runs scored 0-10. Debug and sample sessions are excluded. Tap a card to open the full session report.',
                            style: TextStyle(
                              color: AppColors.textSecondary(context),
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          const Gap(14),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _simChip(
                                context,
                                Icons.play_circle_outline_rounded,
                                'Runs',
                                '${items.length}',
                                AppColors.secondaryText(),
                              ),
                              _simChip(
                                context,
                                Icons.analytics_outlined,
                                'Average',
                                avg.toStringAsFixed(1),
                                _scoreColor(avg),
                              ),
                              _simChip(
                                context,
                                Icons.verified_outlined,
                                'Pass rate',
                                '${items.isEmpty ? 0 : ((passCount / items.length) * 100).round()}%',
                                AppColors.secondaryText(),
                              ),
                              _simChip(
                                context,
                                Icons.emoji_events_outlined,
                                'Best',
                                best.toStringAsFixed(1),
                                AppColors.primaryText(),
                              ),
                            ],
                          ),
                          if (recent.length >= 2) ...[
                            const Gap(16),
                            Row(
                              children: [
                                Icon(
                                  Icons.show_chart_rounded,
                                  size: 16,
                                  color: AppColors.secondaryText(),
                                ),
                                Gap(6),
                                Text(
                                  'Score trend (older → newer)',
                                  style: TextStyle(
                                    color: AppColors.textSecondary(context),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(10),
                            SizedBox(
                              height: 88,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  for (var i = 0; i < recent.length; i++) ...[
                                    if (i > 0) const Gap(5),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            recent[i]
                                                .overallScore
                                                .toStringAsFixed(1),
                                            style: TextStyle(
                                              color: _scoreColor(
                                                recent[i].overallScore,
                                              ),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const Gap(4),
                                          Container(
                                            height: (recent[i].overallScore /
                                                    10.0 *
                                                    56)
                                                .clamp(6.0, 56.0),
                                            decoration: BoxDecoration(
                                              color: _scoreColor(
                                                recent[i].overallScore,
                                              ).withValues(alpha: 0.9),
                                              borderRadius:
                                                  BorderRadius.circular(5),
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
                          if (topWeak.isNotEmpty) ...[
                            const Gap(14),
                            Row(
                              children: [
                                Icon(
                                  Icons.flag_outlined,
                                  size: 16,
                                  color: AppColors.warningText(),
                                ),
                                Gap(6),
                                Text(
                                  'Focus areas across history',
                                  style: TextStyle(
                                    color: AppColors.textSecondary(context),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: topWeak.map((e) {
                                final c = _scoreColor(e.value);
                                return _iconChip(
                                  context,
                                  Icons.trending_down_rounded,
                                  '${e.key}: ${e.value.toStringAsFixed(1)}',
                                  c,
                                );
                              }).toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const Gap(14),
                    Row(
                      children: [
                        Icon(
                          Icons.history_rounded,
                          size: 18,
                          color: AppColors.textSecondary(context),
                        ),
                        Gap(8),
                        Text(
                          'Past sessions',
                          style: TextStyle(
                            color: AppColors.textPrimary(context),
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    ...items.asMap().entries.map((entry) {
                      final i = entry.key;
                      final session = entry.value;
                      final number = items.length - i;
                      return _SimulationSessionCard(
                        session: session,
                        number: number,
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

  Widget _simChip(BuildContext context, IconData icon, String label,
      String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.listBase(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const Gap(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textMuted(context),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SimulationSessionCard extends StatelessWidget {
  final PlayedSession session;
  final int number;

  const _SimulationSessionCard({
    required this.session,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    final score = session.overallScore;
    final color = _scoreColor(score);
    final level = _levelLabel(score);
    final mode = session.mode.name.toLowerCase() == 'voice' ? 'VOICE' : 'CHAT';
    final isVoice = mode == 'VOICE';
    final names = session.evaluations
        .map((e) => friendlyCustomerName(e.customerName))
        .where((n) => n.isNotEmpty)
        .toSet()
        .toList();
    final channels = session.evaluations.map((e) => e.channel).toSet().toList();
    final strength = friendlyEvalText(session.topStrength);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            mouseCursor: SystemMouseCursors.click,
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SessionReportScreen(
                    evaluations: session.evaluations,
                    multitaskingScore: session.multitaskingScore,
                    averageTypingWpm: session.averageTypingWpm,
                    averageWpm: session.averageSpeakingWpm,
                    fillerWordCount: session.fillerWordCount,
                    guidedMode: session.guidedMode,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.listBase(context),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.border(context),
                ),
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 4,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(13),
                          bottomLeft: Radius.circular(13),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Session #$number · ${session.sector.isEmpty ? "Mixed sectors" : session.sector}',
                                        style: TextStyle(
                                          color: AppColors.textPrimary(context),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const Gap(3),
                                      Text(
                                        '${session.evaluations.length} customer${session.evaluations.length == 1 ? "" : "s"} · ${_when(session.completedAt)}',
                                        style: TextStyle(
                                          color:
                                              AppColors.textSecondary(context),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          score.toStringAsFixed(1),
                                          style: TextStyle(
                                            color: color,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 20,
                                            height: 1,
                                          ),
                                        ),
                                        Text(
                                          ' /10',
                                          style: TextStyle(
                                            color: AppColors.textMuted(context),
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Gap(4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: color.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: color),
                                      ),
                                      child: Text(
                                        level,
                                        style: TextStyle(
                                          color: color,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(6),
                                Icon(
                                  Icons.chevron_right,
                                  color: AppColors.textMuted(context),
                                  size: 20,
                                ),
                              ],
                            ),
                            const Gap(10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _iconChip(
                                  context,
                                  isVoice
                                      ? Icons.mic_rounded
                                      : Icons.chat_bubble_outline_rounded,
                                  mode,
                                  isVoice
                                      ? AppColors.primaryText()
                                      : AppColors.secondaryText(),
                                ),
                                _iconChip(
                                  context,
                                  session.guidedMode
                                      ? Icons.menu_book_outlined
                                      : Icons.school_outlined,
                                  session.guidedMode ? 'Guided' : 'Unguided',
                                  session.guidedMode
                                      ? AppColors.secondaryText()
                                      : AppColors.secondaryText(),
                                ),
                                if (session.sector.isNotEmpty)
                                  _iconChip(
                                    context,
                                    Icons.category_outlined,
                                    session.sector,
                                    AppColors.textMuted(context),
                                  ),
                                if (channels.length > 1)
                                  _iconChip(
                                    context,
                                    Icons.layers_outlined,
                                    channels.join(' / ').toUpperCase(),
                                    AppColors.secondaryText(),
                                  ),
                                _iconChip(
                                  context,
                                  score >= 7
                                      ? Icons.verified_outlined
                                      : Icons.priority_high_rounded,
                                  score >= 7
                                      ? 'Pass bar met'
                                      : 'Below pass bar',
                                  score >= 7
                                      ? AppColors.primaryText()
                                      : AppColors.warningText(),
                                ),
                              ],
                            ),
                            if (names.isNotEmpty) ...[
                              const Gap(10),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: names
                                    .take(4)
                                    .map(
                                      (n) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.listBase(context),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                            color: AppColors.border(context),
                                          ),
                                        ),
                                        child: Text(
                                          n,
                                          style: TextStyle(
                                            color: AppColors.textSecondary(
                                                context),
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                            const Gap(10),
                            ScoreScaleBar(
                              score: score,
                              color: color,
                              showMarkerValue: true,
                              barHeight: 8,
                            ),
                            if (strength.isNotEmpty) ...[
                              const Gap(10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    size: 14,
                                    color: AppColors.primaryText(),
                                  ),
                                  const Gap(6),
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Strength: ',
                                            style: TextStyle(
                                              color: AppColors.primaryText(),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              height: 1.35,
                                            ),
                                          ),
                                          TextSpan(
                                            text: strength,
                                            style: TextStyle(
                                              color: AppColors.primaryText(),
                                              fontSize: 12,
                                              height: 1.35,
                                            ),
                                          ),
                                        ],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LessonScoresPanel extends StatelessWidget {
  const LessonScoresPanel({super.key});

  String _confidenceLabel(int? value) {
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

  String _confidenceHint(int? value) {
    switch (value) {
      case 1:
        return 'Trainee said they are not ready to do this alone yet.';
      case 2:
        return 'Trainee can do this with help or a guide open.';
      case 3:
        return 'Trainee feels ready to do this without help.';
      default:
        return 'No self-rating saved for this lesson.';
    }
  }

  List<String> _lessonCriterionIds(Lesson lesson) {
    final ids = <String>{};
    for (final assessment in lesson.assessments) {
      for (final q in assessment.quizQuestions ?? const <QuizQuestion>[]) {
        ids.addAll(q.criterionIds);
      }
    }
    return ids.toList()..sort();
  }

  String _assessmentMix(Lesson lesson) {
    final types = <String>{};
    for (final a in lesson.assessments) {
      switch (a.type) {
        case AssessmentType.quiz:
          types.add('Quiz');
          break;
        case AssessmentType.typing:
          types.add('Typing');
          break;
        case AssessmentType.voice:
          types.add('Voice');
          break;
        case AssessmentType.finalTest:
          types.add('Final');
          break;
      }
    }
    if (types.isEmpty) return 'No assessment items';
    return types.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final categories = trainingData.entries
        .where((e) => e.value.lessons.any((l) => l.isCompleted || l.isUnlocked))
        .toList();
    final scores = <int>[
      for (final entry in trainingData.entries)
        for (final lesson in entry.value.lessons)
          if (lesson.lastScorePercent != null) lesson.lastScorePercent!,
    ];
    final average = scores.isEmpty
        ? null
        : (scores.reduce((a, b) => a + b) / scores.length).round();
    final completedCount = [
      for (final entry in trainingData.entries)
        for (final lesson in entry.value.lessons)
          if (lesson.isCompleted) lesson,
    ].length;
    final lowConfidence = [
      for (final entry in trainingData.entries)
        for (final lesson in entry.value.lessons)
          if (lesson.confidenceRating != null && lesson.confidenceRating! <= 2)
            lesson,
    ].length;
    final passedCount = scores.where((s) => s >= 75).length;

    return _DashboardScroll(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lesson practice',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                const Gap(4),
                Text(
                  'Mini Training lesson completion, practice scores, self-confidence, and the TESDA Elements / performance criteria those assessments support. Practice evidence only. Not an NC II grade.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textMuted(context),
                  ),
                ),
                const Gap(16),
                if (categories.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    decoration: BoxDecoration(
                      color: AppColors.card(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border(context)),
                    ),
                    child: Text(
                      'No lesson progress yet. Open Mini Training, complete a lesson assessment, and results will show here with Element and performance-criteria practice detail.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                  )
                else ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _summaryChip(
                        context,
                        Icons.school_outlined,
                        '$completedCount completed',
                        AppColors.secondaryText(),
                      ),
                      _summaryChip(
                        context,
                        Icons.fact_check_outlined,
                        average == null
                            ? 'No scores yet'
                            : 'Avg $average% · $passedCount passed',
                        AppColors.primaryText(),
                      ),
                      _summaryChip(
                        context,
                        Icons.psychology_outlined,
                        lowConfidence == 0
                            ? 'No low confidence ratings'
                            : '$lowConfidence need more support',
                        AppColors.warningText(),
                      ),
                    ],
                  ),
                  const Gap(12),
                  _overallHistoryCard(context),
                  const Gap(12),
                  _grandFinalCard(context),
                  const Gap(12),
                  for (final entry in categories) ...[
                    _lessonCategoryCard(context, entry.key, entry.value),
                    const Gap(10),
                  ],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryChip(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const Gap(6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagChip(
    BuildContext context,
    String label, {
    Color? color,
  }) {
    final c = color ?? AppColors.secondaryText();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.withValues(alpha: 0.28)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: c,
        ),
      ),
    );
  }

  Widget _lessonCategoryCard(
    BuildContext context,
    String name,
    TrainingCategoryData data,
  ) {
    final done = data.lessons.where((l) => l.isCompleted).length;
    final scored = data.lessons.where((l) => l.lastScorePercent != null).length;
    final elementIds = categoryElementIds(data);
    final catScores = [
      for (final l in data.lessons)
        if (l.lastScorePercent != null) l.lastScorePercent!,
    ];
    final catAvg = catScores.isEmpty
        ? null
        : (catScores.reduce((a, b) => a + b) / catScores.length).round();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.completeTint(context),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.menu_book_rounded,
                  size: 16,
                  color: AppColors.successText(),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    const Gap(2),
                    Text(
                      '$done of ${data.lessons.length} complete · $scored scored${catAvg == null ? '' : ' · category avg $catAvg%'}',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (data.lastFinalScorePercent != null || data.isCompleted) ...[
            const Gap(10),
            Row(
              children: [
                Icon(Icons.verified_outlined, size: 16, color: AppColors.secondaryText()),
                const Gap(6),
                Expanded(
                  child: Text(
                    data.lastFinalScorePercent == null
                        ? 'Category final: completed (score not stored on older attempts)'
                        : 'Category final: ${data.lastFinalScorePercent}% practice${data.isCompleted ? ' · passed' : ''}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
              ],
            ),
          ],
          Builder(
            builder: (context) {
              final attempts =
                  MiniTrainingProgress.attemptsForCategory(name);
              if (attempts.length < 2) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(top: 10),
                child: _MiniScoreHistoryChart(
                  values: [
                    for (final a in attempts) a.scorePercent.toDouble(),
                  ],
                  labels: _attemptLabels(attempts),
                  dates: _attemptDates(attempts),
                  notes: _attemptNotes(attempts, includeCategory: false),
                  details: _attemptDetails(attempts, includeCategory: false),
                  label: 'Assessment history in this category',
                ),
              );
            },
          ),
          if (elementIds.isNotEmpty) ...[
            const Gap(10),
            Text(
              'Supports these Elements',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary(context),
              ),
            ),
            const Gap(6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final id in elementIds)
                  _tagChip(
                    context,
                    '$id · ${elementTitle(id)}',
                    color: AppColors.secondaryText(),
                  ),
              ],
            ),
            const Gap(4),
            Text(
              'Tags come from the assessment items in this category. A lesson can support more than one Element when the same skill appears in more than one TR outcome.',
              style: TextStyle(
                fontSize: 10,
                height: 1.35,
                color: AppColors.textMuted(context),
              ),
            ),
          ],
          const Gap(10),
          for (final lesson in data.lessons)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                decoration: BoxDecoration(
                  color: AppColors.listBase(context),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          lesson.isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked,
                          size: 18,
                          color: lesson.isCompleted
                              ? AppColors.successText()
                              : AppColors.textMuted(context),
                        ),
                        const Gap(8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Lesson ${lesson.order}: ${lesson.title}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: lesson.isCompleted
                                      ? AppColors.textPrimary(context)
                                      : AppColors.textMuted(context),
                                ),
                              ),
                              const Gap(3),
                              Text(
                                _assessmentMix(lesson),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textMuted(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: lesson.lastScorePercent == null
                                ? AppColors.chipBg(context)
                                : (lesson.lastScorePercent! >= 75
                                    ? AppColors.completeTint(context)
                                    : AppColors.warningTint(context)),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: lesson.lastScorePercent == null
                                  ? AppColors.border(context)
                                  : (lesson.lastScorePercent! >= 75
                                      ? AppColors.success(context)
                                          .withValues(alpha: 0.35)
                                      : AppColors.warningText()
                                          .withValues(alpha: 0.35)),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                lesson.lastScorePercent == null
                                    ? Icons.hourglass_empty_rounded
                                    : (lesson.lastScorePercent! >= 75
                                        ? Icons.check_rounded
                                        : Icons.priority_high_rounded),
                                size: 12,
                                color: lesson.lastScorePercent == null
                                    ? AppColors.textMuted(context)
                                    : (lesson.lastScorePercent! >= 75
                                        ? AppColors.successText()
                                        : AppColors.warningText()),
                              ),
                              const Gap(4),
                              Text(
                                lesson.lastScorePercent == null
                                    ? 'No score'
                                    : '${lesson.lastScorePercent}%',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: lesson.lastScorePercent == null
                                      ? AppColors.textMuted(context)
                                      : (lesson.lastScorePercent! >= 75
                                          ? AppColors.successText()
                                          : AppColors.warningText()),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        Icon(
                          Icons.psychology_outlined,
                          size: 13,
                          color: AppColors.textMuted(context),
                        ),
                        const Gap(4),
                        Expanded(
                          child: Text(
                            'Confidence: ${_confidenceLabel(lesson.confidenceRating)} · ${_confidenceHint(lesson.confidenceRating)}',
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.35,
                              color: AppColors.textSecondary(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Builder(
                      builder: (context) {
                        final elems = lessonElementIds(lesson);
                        final crits = _lessonCriterionIds(lesson);
                        if (elems.isEmpty && crits.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (elems.isNotEmpty) ...[
                              const Gap(8),
                              Text(
                                'Elements this lesson supports',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textMuted(context),
                                ),
                              ),
                              const Gap(4),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  for (final id in elems)
                                    _tagChip(
                                      context,
                                      '$id · ${elementShortLabel(id)}',
                                    ),
                                ],
                              ),
                            ],
                            if (crits.isNotEmpty) ...[
                              const Gap(8),
                              Text(
                                'Performance criteria practiced',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textMuted(context),
                                ),
                              ),
                              const Gap(4),
                              ...crits.map((id) {
                                final pct = lesson.lastCriterionPercents[id];
                                final label = criterionLabel(id);
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 72,
                                        child: Text(
                                          criterionShortLabel(id),
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: pct == null
                                                ? AppColors.textMuted(context)
                                                : (pct >= 75
                                                    ? AppColors.successText()
                                                    : AppColors.warningText()),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          pct == null
                                              ? label
                                              : '$label · practice $pct%',
                                          style: TextStyle(
                                            fontSize: 11,
                                            height: 1.3,
                                            color: AppColors.textSecondary(
                                                context),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ],
                        );
                      },
                    ),
                    if (lesson.lastElementPercents.isNotEmpty) ...[
                      const Gap(6),
                      Text(
                        'Element practice from last attempt: ${lesson.lastElementPercents.entries.map((e) => '${e.key} ${e.value}%').join(' · ')}',
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.3,
                          color: AppColors.textMuted(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _overallHistoryCard(BuildContext context) {
    final series = MiniTrainingProgress.allScoreSeries();
    final attempts = MiniTrainingProgress.assessmentAttempts;
    final labels = _attemptLabels(attempts);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mini Training score history',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary(context),
            ),
          ),
          const Gap(4),
          Text(
            series.isEmpty
                ? 'Complete lesson, category final, or Grand Final assessments to build a trend line.'
                : '${attempts.length} saved attempts · includes lessons, category finals, and Grand Final when taken.',
            style: TextStyle(
              fontSize: 11,
              height: 1.35,
              color: AppColors.textMuted(context),
            ),
          ),
          if (series.length >= 2) ...[
            const Gap(10),
            _MiniScoreHistoryChart(
              values: series,
              labels: labels,
              dates: _attemptDates(attempts),
              notes: _attemptNotes(attempts, includeCategory: true),
              details: _attemptDetails(attempts, includeCategory: true),
              label: 'All Mini Training assessment attempts',
            ),
          ] else if (series.length == 1) ...[
            const Gap(8),
            Text(
              'Latest attempt: ${series.first.round()}%. Take another assessment to see a trend line.',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary(context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _grandFinalCard(BuildContext context) {
    final score = MiniTrainingProgress.lastGrandFinalScorePercent;
    final passed = MiniTrainingProgress.grandFinalPassed;
    final unlocked = MiniTrainingProgress.grandFinalUnlocked;
    final gfAttempts = [
      for (final a in MiniTrainingProgress.assessmentAttempts)
        if (a.type == 'grand_final') a,
    ];
    final gfSeries = [
      for (final a in gfAttempts) a.scorePercent.toDouble(),
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.emoji_events_outlined, size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Expanded(
                child: Text(
                  'Grand Final',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary(context),
                  ),
                ),
              ),
              Text(
                !unlocked
                    ? 'Locked'
                    : (passed
                        ? (score == null ? 'Passed' : 'Passed · $score%')
                        : 'Unlocked'),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: passed
                      ? AppColors.successText()
                      : AppColors.textSecondary(context),
                ),
              ),
            ],
          ),
          const Gap(6),
          Text(
            'Covers skills across categories. Practice pass mark 75%. Not an NC II result.',
            style: TextStyle(
              fontSize: 11,
              height: 1.35,
              color: AppColors.textMuted(context),
            ),
          ),
          if (gfSeries.length >= 2) ...[
            const Gap(10),
            _MiniScoreHistoryChart(
              values: gfSeries,
              labels: _attemptLabels(gfAttempts),
              dates: _attemptDates(gfAttempts),
              notes: _attemptNotes(gfAttempts, includeCategory: false),
              details: _attemptDetails(gfAttempts, includeCategory: false),
              label: 'Grand Final attempts',
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniScoreHistoryChart extends StatefulWidget {
  final List<double> values;
  final String label;
  final List<String>? labels;
  final List<DateTime>? dates;
  final List<String>? notes;
  final List<String>? details;

  const _MiniScoreHistoryChart({
    required this.values,
    required this.label,
    this.labels,
    this.dates,
    this.notes,
    this.details,
  });

  @override
  State<_MiniScoreHistoryChart> createState() => _MiniScoreHistoryChartState();
}

class _MiniScoreHistoryChartState extends State<_MiniScoreHistoryChart> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpLatest());
  }

  @override
  void didUpdateWidget(covariant _MiniScoreHistoryChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.values.length != widget.values.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _jumpLatest());
    }
  }

  void _jumpLatest() {
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    if (max > 0) _controller.jumpTo(max);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _axisLabel(BuildContext context, double value, Color color) {
    return Text(
      value.toStringAsFixed(0),
      style: TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w700,
        color: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final values = widget.values;
    if (values.isEmpty) return const SizedBox.shrink();
    final latest = values.last;
    final notes = widget.notes;
    final hasNotes = notes != null && notes.length == values.length;
    final pointW = hasNotes ? 88.0 : 62.0;
    final chartH = hasNotes ? 158.0 : 134.0;
    final chartW = (values.length * pointW).clamp(pointW * 4, 100000.0);
    final minV = values.reduce((a, b) => a < b ? a : b);
    final maxV = values.reduce((a, b) => a > b ? a : b);
    final lo = (minV - 10).clamp(0.0, 90.0);
    final hi = (maxV + 5).clamp(10.0, 100.0);
    final span = (hi - lo).clamp(1.0, 100.0);
    final mid = lo <= 75 && 75 <= hi ? 75.0 : (lo + hi) / 2;
    final dates = widget.dates;
    final hasDates = dates != null && dates.length == values.length;
    final details = widget.details;
    final hasDetails = details != null && details.length == values.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary(context),
                ),
              ),
            ),
            Text(
              '${latest.round()}% latest · ${values.length} attempts',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.textMuted(context),
              ),
            ),
          ],
        ),
        const Gap(6),
        SizedBox(
          height: chartH,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 26,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _axisLabel(context, hi, AppColors.textMuted(context)),
                    _axisLabel(
                      context,
                      mid,
                      mid == 75.0
                          ? AppColors.secondaryText()
                          : AppColors.textMuted(context),
                    ),
                    _axisLabel(context, lo, AppColors.textMuted(context)),
                  ],
                ),
              ),
              const Gap(4),
              Expanded(
                child: Scrollbar(
                  controller: _controller,
                  thumbVisibility: values.length > 7,
                  child: SingleChildScrollView(
                    controller: _controller,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: chartW,
                      height: chartH,
                      child: CustomPaint(
                        painter: _MiniScoreLinePainter(
                          values: values,
                          dates: hasDates ? dates : null,
                          notes: hasNotes ? notes : null,
                          lo: lo,
                          span: span,
                          passY: 75,
                          lineColor: AppColors.primaryText(),
                          gridColor: AppColors.border(context),
                          fillColor:
                              AppColors.primaryText().withValues(alpha: 0.10),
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
        if (widget.labels != null &&
            widget.labels!.length == values.length &&
            values.length >= 2) ...[
          const Gap(6),
          Row(
            children: [
              Expanded(
                child: Text(
                  'First: ${widget.labels!.first}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.textMuted(context),
                  ),
                ),
              ),
              const Gap(8),
              Expanded(
                child: Text(
                  'Latest: ${widget.labels!.last}',
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
        const Gap(4),
        Text(
          hasNotes
              ? 'Dots are saved attempts, oldest at left. Under each dot: the date it was saved, then the lesson or final it came from. The dashed line is the 75% pass mark. The scale zooms to your scores so small changes show.'
              : 'Dots are saved attempts, oldest at left. The date under each dot is when that attempt was saved. The dashed line is the 75% pass mark. The scale zooms to your scores so small changes show.',
          style: TextStyle(
            fontSize: 10,
            height: 1.3,
            color: AppColors.textMuted(context),
          ),
        ),
        if (hasDetails) ...[
          const Gap(8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final d in details!)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.listBase(context),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border(context)),
                  ),
                  child: Text(
                    d,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                ),
            ],
          ),
        ],
        if (values.length > 7) ...[
          const Gap(2),
          Text(
            'Scroll sideways to see earlier attempts. The chart opens on the latest attempt.',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textMuted(context),
            ),
          ),
        ],
      ],
    );
  }
}

class _MiniScoreLinePainter extends CustomPainter {
  final List<double> values;
  final List<DateTime>? dates;
  final List<String>? notes;
  final double lo;
  final double span;
  final double passY;
  final Color lineColor;
  final Color gridColor;
  final Color fillColor;
  final Color labelColor;

  _MiniScoreLinePainter({
    required this.values,
    required this.dates,
    this.notes,
    required this.lo,
    required this.span,
    required this.passY,
    required this.lineColor,
    required this.gridColor,
    required this.fillColor,
    required this.labelColor,
  });

  String _dateLabel(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final n = values.length;
    final hasNotes = notes != null && notes!.isNotEmpty;
    const leftPad = 12.0;
    const rightPad = 12.0;
    const plotTop = 20.0;
    final plotBottom = size.height - (hasNotes ? 36.0 : 22.0);
    final plotH = (plotBottom - plotTop).clamp(20.0, size.height);
    final usableW = size.width - leftPad - rightPad;
    final step = n == 1 ? 0.0 : usableW / (n - 1);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (var g = 0; g < 3; g++) {
      final y = plotTop + plotH * (g / 2);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (passY >= lo && passY <= lo + span) {
      final passPaint = Paint()
        ..color = labelColor.withValues(alpha: 0.7)
        ..strokeWidth = 1;
      final passDy =
          plotBottom - ((passY - lo) / span).clamp(0.0, 1.0) * plotH;
      const dash = 4.0;
      var x = leftPad;
      while (x < size.width - rightPad) {
        canvas.drawLine(
          Offset(x, passDy),
          Offset((x + dash).clamp(leftPad, size.width - rightPad), passDy),
          passPaint,
        );
        x += dash * 2;
      }
    }

    final points = <Offset>[];
    for (var i = 0; i < n; i++) {
      final x = leftPad + step * i;
      final t = ((values[i] - lo) / span).clamp(0.0, 1.0);
      points.add(Offset(x, plotBottom - t * plotH));
    }

    if (n >= 2) {
      final path = Path();
      final fill = Path();
      for (var i = 0; i < n; i++) {
        if (i == 0) {
          path.moveTo(points[i].dx, points[i].dy);
          fill.moveTo(points[i].dx, plotBottom);
          fill.lineTo(points[i].dx, points[i].dy);
        } else {
          path.lineTo(points[i].dx, points[i].dy);
          fill.lineTo(points[i].dx, points[i].dy);
        }
      }
      fill.lineTo(points.last.dx, plotBottom);
      fill.close();
      canvas.drawPath(fill, Paint()..color = fillColor);
      canvas.drawPath(
        path,
        Paint()
          ..color = lineColor
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
    }

    final tp = TextPainter(textDirection: TextDirection.ltr);
    for (var i = 0; i < n; i++) {
      final p = points[i];
      final isLatest = i == n - 1;
      canvas.drawCircle(
        p,
        isLatest ? 4.5 : 3.0,
        Paint()..color = lineColor.withValues(alpha: isLatest ? 1 : 0.7),
      );
      canvas.drawCircle(
        p,
        isLatest ? 1.9 : 1.2,
        Paint()..color = const Color(0xFFFFFFFF),
      );

      tp.text = TextSpan(
        text: '${values[i].round()}%',
        style: TextStyle(
          color: isLatest ? lineColor : labelColor,
          fontSize: 9,
          fontWeight: isLatest ? FontWeight.w800 : FontWeight.w600,
        ),
      );
      tp.layout();
      tp.paint(canvas, Offset(p.dx - tp.width / 2, p.dy - tp.height - 5));

      if (dates != null && i < dates!.length) {
        tp.text = TextSpan(
          text: _dateLabel(dates![i]),
          style: TextStyle(
            color: isLatest ? lineColor : labelColor,
            fontSize: 8.5,
            fontWeight: FontWeight.w600,
          ),
        );
        tp.layout();
        tp.paint(canvas, Offset(p.dx - tp.width / 2, plotBottom + 4));
      }
      if (notes != null && i < notes!.length) {
        var note = notes![i];
        if (note.length > 18) note = '${note.substring(0, 17)}…';
        tp.text = TextSpan(
          text: note,
          style: TextStyle(
            color: isLatest ? lineColor : labelColor,
            fontSize: 7.5,
            fontWeight: FontWeight.w600,
          ),
        );
        tp.layout();
        tp.paint(canvas, Offset(p.dx - tp.width / 2, plotBottom + 16));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MiniScoreLinePainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.dates != dates ||
        oldDelegate.notes != notes ||
        oldDelegate.lo != lo ||
        oldDelegate.span != span ||
        oldDelegate.lineColor != lineColor;
  }
}

class SessionHistoryPanel extends StatelessWidget {
  const SessionHistoryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.listBase(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.border(context),
                    ),
                  ),
                  child: TabBar(
                    indicator: BoxDecoration(
                      color: AppColors.completeTint(context),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    labelColor: AppColors.primaryText(),
                    unselectedLabelColor: AppColors.textMuted(context),
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                    tabs: [
                      Tab(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.school_outlined, size: 16),
                            SizedBox(width: 6),
                            Text('Lesson'),
                          ],
                        ),
                      ),
                      Tab(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.smart_toy_outlined, size: 16),
                            SizedBox(width: 6),
                            Text('Sessions'),
                          ],
                        ),
                      ),
                      Tab(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.groups_outlined, size: 16),
                            SizedBox(width: 6),
                            Text('Live Sessions'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                LessonScoresPanel(),
                SimulationHistoryPanel(),
                LiveCoachingHistoryPanel(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardScroll extends StatefulWidget {
  final EdgeInsets padding;
  final List<Widget> children;

  const _DashboardScroll({required this.padding, required this.children});

  @override
  State<_DashboardScroll> createState() => _DashboardScrollState();
}

class _DashboardScrollState extends State<_DashboardScroll> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      thumbVisibility: true,
      interactive: true,
      child: ListView(
        controller: _controller,
        primary: false,
        padding: widget.padding,
        children: widget.children,
      ),
    );
  }
}
