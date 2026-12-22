import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:trainixprogram/models/training/element_tags.dart';
import 'package:trainixprogram/models/training/training_categories.dart';
import 'package:trainixprogram/widgets/training_tag_chip.dart';

class ElementEvidencePanel extends StatelessWidget {
  const ElementEvidencePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final itemCounts = <String, int>{
      for (final id in elementTitles.keys) id: 0,
    };
    final modulesByElement = <String, Set<String>>{
      for (final id in elementTitles.keys) id: <String>{},
    };
    final scoresByElement = <String, List<int>>{
      for (final id in elementTitles.keys) id: <int>[],
    };
    final criterionCounts = <String, int>{};

    for (final entry in trainingData.entries) {
      final category = entry.value;
      for (final lesson in category.lessons) {
        final ids = lessonElementIds(lesson);
        for (final assessment in lesson.assessments) {
          for (final question
              in assessment.quizQuestions ?? const <QuizQuestion>[]) {
            for (final id in question.elementIds) {
              itemCounts[id] = (itemCounts[id] ?? 0) + 1;
            }
            for (final c in question.criterionIds) {
              criterionCounts[c] = (criterionCounts[c] ?? 0) + 1;
            }
          }
        }
        for (final id in ids) {
          modulesByElement[id]?.add(entry.key);
          final score = lesson.lastScorePercent;
          if (score != null) scoresByElement[id]?.add(score);
        }
      }
      for (final assessment in category.finalAssessments) {
        for (final question
            in assessment.quizQuestions ?? const <QuizQuestion>[]) {
          for (final id in question.elementIds) {
            itemCounts[id] = (itemCounts[id] ?? 0) + 1;
            modulesByElement[id]?.add(entry.key);
          }
          for (final c in question.criterionIds) {
            criterionCounts[c] = (criterionCounts[c] ?? 0) + 1;
          }
        }
      }
    }

    for (final assessment in grandFinalAssessments) {
      for (final question in assessment.quizQuestions ?? const <QuizQuestion>[]) {
        for (final id in question.elementIds) {
          itemCounts[id] = (itemCounts[id] ?? 0) + 1;
          modulesByElement[id]?.add('Grand Final');
        }
        for (final c in question.criterionIds) {
          criterionCounts[c] = (criterionCounts[c] ?? 0) + 1;
        }
      }
    }

    final units = <String, List<String>>{};
    for (final id in elementTitles.keys) {
      units.putIfAbsent(elementUnit(id), () => []).add(id);
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Text(
              'Element evidence',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary(context),
              ),
            ),
            const Gap(4),
            Text(
              'Each row is a TESDA Element. The item count comes from tagged practice questions. The score is the saved lesson score for the lessons that teach that Element. This is practice evidence only, not a TESDA grade.',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: AppColors.textMuted(context),
              ),
            ),
            for (final unit in units.keys) ...[
              const Gap(16),
              Container(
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
                        TrainingTagChip(
                          label: unit,
                          icon: Icons.workspace_premium_outlined,
                          emphasized: true,
                        ),
                        const Gap(8),
                        Expanded(
                          child: Text(
                            unitTitle(unit),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    for (final id in units[unit]!) ...[
                      _elementRow(
                        context,
                        id,
                        itemCounts[id] ?? 0,
                        modulesByElement[id]?.length ?? 0,
                        _average(scoresByElement[id] ?? const []),
                        criterionCounts,
                      ),
                      if (id != units[unit]!.last) const Gap(10),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  int? _average(List<int> scores) {
    if (scores.isEmpty) return null;
    final total = scores.reduce((a, b) => a + b);
    return (total / scores.length).round();
  }

  Widget _elementRow(
    BuildContext context,
    String id,
    int itemCount,
    int moduleCount,
    int? average,
    Map<String, int> criterionCounts,
  ) {
    final hasScore = average != null;
    final criteria = criterionCounts.entries
        .where((e) => e.key.startsWith('$id-PC'))
        .toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$id  ${elementTitle(id)}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
              const Gap(3),
              Text(
                '$itemCount practice items across $moduleCount modules',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted(context),
                ),
              ),
              const Gap(2),
              Text(
                criteria.isEmpty
                    ? 'No criterion tags yet'
                    : 'By criterion: ${criteria.map((e) => '${e.key.split('-').last} ${e.value}').join(', ')}',
                style: TextStyle(
                  fontSize: 10,
                  height: 1.35,
                  color: AppColors.textMuted(context),
                ),
              ),
            ],
          ),
        ),
        const Gap(12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              hasScore ? '$average%' : 'No score yet',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: hasScore
                    ? AppColors.textPrimary(context)
                    : AppColors.textMuted(context),
              ),
            ),
            const Gap(4),
            Container(
              width: 92,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.surface(context),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.border(context)),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: (average ?? 0) / 100,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.successText(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
