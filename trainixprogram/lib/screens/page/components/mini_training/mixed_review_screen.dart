import 'dart:math';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:trainixprogram/models/training/training_categories.dart';

class MixedReviewScreen extends StatefulWidget {
  final bool weakOnly;

  const MixedReviewScreen({super.key, this.weakOnly = false});

  @override
  State<MixedReviewScreen> createState() => _MixedReviewScreenState();
}

class _ReviewItem {
  final String categoryName;
  final QuizQuestion question;

  _ReviewItem(this.categoryName, this.question);
}

class _MixedReviewScreenState extends State<MixedReviewScreen> {
  final List<_ReviewItem> _items = <_ReviewItem>[];
  int _index = 0;
  int _correct = 0;
  int? _picked;
  bool _answered = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _buildItems();
  }

  int _wrongFor(QuizQuestion question) {
    final stat = MiniTrainingProgress.quizItemStats[question.question.trim()];
    return stat?.wrong ?? 0;
  }

  DateTime? _lastSeenFor(QuizQuestion question) {
    return MiniTrainingProgress.quizItemStats[question.question.trim()]
        ?.lastSeen;
  }

  int _compareWeak(_ReviewItem a, _ReviewItem b) {
    final byWrong = _wrongFor(b.question).compareTo(_wrongFor(a.question));
    if (byWrong != 0) return byWrong;
    final aSeen = _lastSeenFor(a.question);
    final bSeen = _lastSeenFor(b.question);
    if (aSeen == null && bSeen == null) return 0;
    if (aSeen == null) return -1;
    if (bSeen == null) return 1;
    return aSeen.compareTo(bSeen);
  }

  void _buildWeakItems() {
    final candidates = <_ReviewItem>[];
    for (final entry in trainingData.entries) {
      final pool = <_ReviewItem>[];
      for (final lesson in entry.value.lessons) {
        if (!lesson.isCompleted) continue;
        for (final assessment in lesson.assessments) {
          final questions = assessment.quizQuestions;
          if (questions == null) continue;
          for (final q in questions) {
            if (_wrongFor(q) <= 0) continue;
            pool.add(_ReviewItem(entry.key, q));
          }
        }
      }
      if (pool.isEmpty) continue;
      pool.sort(_compareWeak);
      candidates.addAll(pool.take(2));
    }
    candidates.sort(_compareWeak);
    _items.addAll(candidates.take(5));
  }

  void _buildItems() {
    final random = Random();
    _items.clear();
    _index = 0;
    _correct = 0;
    _picked = null;
    _answered = false;
    _done = false;
    if (widget.weakOnly) {
      _buildWeakItems();
      return;
    }
    final pools = <String, List<QuizQuestion>>{};
    for (final entry in trainingData.entries) {
      if (!entry.value.isCompleted) continue;
      final pool = <QuizQuestion>[];
      for (final lesson in entry.value.lessons) {
        for (final assessment in lesson.assessments) {
          final questions = assessment.quizQuestions;
          if (questions == null) continue;
          pool.addAll(questions);
        }
      }
      if (pool.isEmpty) continue;
      pool.shuffle(random);
      pools[entry.key] = pool;
    }

    final names = pools.keys.toList()..shuffle(random);
    var added = true;
    while (_items.length < 5 && added) {
      added = false;
      for (final name in names) {
        if (_items.length >= 5) break;
        final pool = pools[name]!;
        if (pool.isEmpty) continue;
        _items.add(_ReviewItem(name, pool.removeAt(0)));
        added = true;
      }
    }
  }

  void _pick(int index) {
    if (_answered) return;
    final item = _items[_index];
    final isCorrect = index == item.question.correctIndex;
    setState(() {
      _picked = index;
      _answered = true;
      if (isCorrect) _correct++;
    });
    if (widget.weakOnly) {
      MiniTrainingProgress.recordQuizItemResult(item.question.question, isCorrect);
    }
  }

  void _next() {
    setState(() {
      if (_index >= _items.length - 1) {
        _done = true;
        return;
      }
      _index++;
      _picked = null;
      _answered = false;
    });
  }

  void _restart() {
    setState(() {
      _buildItems();
    });
  }

  Widget _optionRow(int index) {
    final item = _items[_index];
    final q = item.question;
    final isCorrect = index == q.correctIndex;
    final isPicked = index == _picked;

    Color border = AppColors.border(context);
    Color bg = AppColors.card(context);
    Color text = AppColors.textPrimary(context);
    IconData? icon;
    Color iconColor = AppColors.textMuted(context);

    if (_answered) {
      if (isCorrect) {
        border = AppColors.success(context).withValues(alpha: 0.6);
        bg = AppColors.completeTint(context);
        text = AppColors.successText();
        icon = Icons.check_circle_rounded;
        iconColor = AppColors.successText();
      } else if (isPicked) {
        border = AppColors.errorStrongText().withValues(alpha: 0.5);
        text = AppColors.errorStrongText();
        icon = Icons.cancel_rounded;
        iconColor = AppColors.errorStrongText();
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => _pick(index),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  q.options[index],
                  style: TextStyle(fontSize: 14, height: 1.4, color: text),
                ),
              ),
              if (icon != null) ...[
                const Gap(8),
                Icon(icon, size: 18, color: iconColor),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _questionCard() {
    final item = _items[_index];
    final q = item.question;
    final correctText = q.options[q.correctIndex];
    final wrong = _answered && _picked != q.correctIndex;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Question ${_index + 1} of ${_items.length}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textMuted(context),
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.nextTint(context),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border(context)),
              ),
              child: Text(
                item.categoryName,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryText(),
                ),
              ),
            ),
          ],
        ),
        const Gap(12),
        Text(
          q.question,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.4,
            color: AppColors.textPrimary(context),
          ),
        ),
        const Gap(14),
        for (var i = 0; i < q.options.length; i++) _optionRow(i),
        if (_answered) ...[
          const Gap(4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            decoration: BoxDecoration(
              color: wrong
                  ? AppColors.warningWash(context)
                  : AppColors.completeTint(context),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: wrong
                    ? AppColors.warning(context).withValues(alpha: 0.4)
                    : AppColors.success(context).withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wrong ? 'Not quite' : 'Correct',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: wrong
                        ? AppColors.warningText()
                        : AppColors.successText(),
                  ),
                ),
                const Gap(2),
                Text(
                  wrong ? 'Best answer: $correctText' : correctText,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                if (q.explanation != null &&
                    q.explanation!.trim().isNotEmpty) ...[
                  const Gap(4),
                  Text(
                    q.explanation!,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Gap(12),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: _next,
              child: Text(
                _index >= _items.length - 1 ? 'See results' : 'Next question',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _summaryCard() {
    final total = _items.length;
    final percent = total == 0 ? 0 : ((_correct / total) * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.weakOnly ? 'Spaced review complete' : 'Review complete',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary(context),
          ),
        ),
        const Gap(6),
        Text(
          'You got $_correct of $total correct.',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary(context),
          ),
        ),
        const Gap(4),
        Text(
          'That is $percent percent on this mixed set.',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary(context),
          ),
        ),
        const Gap(12),
        Text(
          widget.weakOnly
              ? 'Spaced review is practice only. A correct answer lowers the wrong count for that item. It does not change your lesson scores, your category progress or your Grand Final.'
              : 'Mixed review is practice only. It does not change your lesson scores, your category progress or your Grand Final.',
          style: TextStyle(
            fontSize: 12,
            height: 1.4,
            color: AppColors.textMuted(context),
          ),
        ),
        const Gap(16),
        Row(
          children: [
            ElevatedButton(
              onPressed: _restart,
              child: const Text('Review again'),
            ),
            const Gap(12),
            OutlinedButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('Close'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _emptyCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.weakOnly
              ? 'No weak items to review yet'
              : 'Mixed review is not ready yet',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary(context),
          ),
        ),
        const Gap(6),
        Text(
          widget.weakOnly
              ? 'Answer some lesson quizzes first. Items you miss appear here for a short review.'
              : 'Finish at least two categories. The review then mixes questions from the categories you passed.',
          style: TextStyle(
            fontSize: 13,
            height: 1.4,
            color: AppColors.textSecondary(context),
          ),
        ),
        const Gap(16),
        OutlinedButton(
          onPressed: () => Navigator.of(context).maybePop(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget body;
    if (_items.isEmpty) {
      body = _emptyCard();
    } else if (_done) {
      body = _summaryCard();
    } else {
      body = _questionCard();
    }

    return Scaffold(
      backgroundColor: AppColors.scaffold(context),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.scaffold(context),
        foregroundColor: AppColors.textPrimary(context),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          widget.weakOnly ? 'Spaced review' : 'Mixed review',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              decoration: BoxDecoration(
                color: AppColors.card(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border(context)),
              ),
              child: body,
            ),
          ),
        ),
      ),
    );
  }
}
