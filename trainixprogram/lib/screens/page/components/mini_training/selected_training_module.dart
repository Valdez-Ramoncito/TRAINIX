import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/models/trainix_debug.dart';
import 'package:trainixprogram/models/training/element_tags.dart';
import 'package:trainixprogram/models/training/lesson_dialogues.dart';
import 'package:trainixprogram/models/training/performance_criteria.dart';
import 'package:trainixprogram/models/training/script_personalization.dart';
import 'package:trainixprogram/models/training/training_categories.dart';
import 'package:trainixprogram/models/training/voice_line_player.dart';
import 'package:trainixprogram/screens/page/components/mini_training/combined_assessment_screen.dart';
import 'package:trainixprogram/services/training_progress_repository.dart';

class CategoryModule extends StatefulWidget {
  final Lesson lesson;
  final String categoryName;

  const CategoryModule({
    super.key,
    required this.lesson,
    required this.categoryName,
  });

  @override
  State<CategoryModule> createState() => _CategoryModuleState();
}

class _CategoryModuleState extends State<CategoryModule> {
  int? _microSelected;
  bool _microRevealed = false;
  bool _explainRevealed = false;
  int? _replyPicked;
  final List<int> _orderPicked = <int>[];

  static const Map<String, String> _keyTerms = {
    'coherent': 'The parts follow a clear order that is easy to follow.',
    'concise': 'Short and direct, with no extra words.',
    'paraphrase': "Say the customer's meaning back in your own words.",
    'inflection': 'The rise and fall of your voice as you speak.',
    'empathy': 'Showing that you understand how the customer feels.',
    'escalate': 'Pass the case to a higher level when it is outside your scope.',
    'filler': 'A sound such as um or like that adds no meaning.',
    'enunciation': 'Saying each sound and word clearly.',
    'reframe': 'Say the same fact in a more positive, helpful way.',
    'root cause': "The real reason behind the customer's problem.",
    'verification': 'Checking identity or account details before sharing information.',
    'compensation': 'Something given to make up for a problem, within policy limits.',
    'hold': 'Ask the customer to wait while you check or act.',
    'callback': 'A promise to call the customer back at a stated time.',
  };

  Map<String, dynamic>? _recallItem() {
    final category = trainingData[widget.categoryName];
    if (category == null) return null;
    final idx = category.lessons.indexWhere((l) => l.id == widget.lesson.id);
    if (idx <= 0) return null;
    final earlier = category.lessons[idx - 1];
    for (final a in earlier.assessments) {
      final questions = a.quizQuestions;
      if (questions == null || questions.isEmpty) continue;
      final item = questions.first;
      return {
        'q': item.question,
        'options': item.options,
        'correct': item.correctIndex,
        'explain': item.explanation ?? '',
        'from': earlier.title,
      };
    }
    return null;
  }

  Widget? _recallPanel() {
    final item = _recallItem();
    if (item == null) return null;
    final options = (item['options'] as List).cast<String>();
    final correct = item['correct'] as int;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.primaryWash(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary(context).withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.quiz_outlined,
                  size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Quick recall (practice only)',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryText(),
                ),
              ),
            ],
          ),
          const Gap(6),
          Text(
            'Not graded. Recall an earlier lesson before you read this one.',
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(4),
          Text(
            'From: ${item['from']}',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(10),
          Text(
            item['q'] as String,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary(context),
            ),
          ),
          const Gap(10),
          for (var i = 0; i < options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _microSelected = i;
                    _microRevealed = true;
                  });
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.card(context),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _microRevealed && i == correct
                          ? AppColors.success(context)
                          : _microRevealed &&
                                  _microSelected == i &&
                                  i != correct
                              ? AppColors.warning(context)
                              : AppColors.border(context),
                    ),
                  ),
                  child: Text(
                    options[i],
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
              ),
            ),
          if (_microRevealed) ...[
            const Gap(8),
            Text(
              _microSelected == correct
                  ? 'Correct. ${item['explain']}'
                  : 'Not quite. ${item['explain']}',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: AppColors.textSecondary(context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget? _dialogueCard() {
    final dialogue = dialogueForLesson(widget.lesson.id);
    if (dialogue == null) return null;
    final picked = _replyPicked;
    final answered = picked != null;
    final correct = picked == dialogue.bestIndex;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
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
              Icon(Icons.forum_outlined,
                  size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Customer reply',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Choose the best reply. Then say it aloud in your own voice.',
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.person_outline_rounded,
                    size: 16, color: AppColors.textMuted(context)),
                const Gap(8),
                Expanded(
                  child: Text(
                    'Customer: ${dialogue.customerLine}',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(10),
          for (var i = 0; i < dialogue.replies.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _replyTile(
                index: i,
                text: dialogue.replies[i],
                dialogue: dialogue,
                picked: picked,
              ),
            ),
          if (answered) ...[
            Text(
              correct ? 'Best reply.' : 'Not the best reply.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: correct
                    ? AppColors.successText()
                    : AppColors.errorStrongText(),
              ),
            ),
            const Gap(4),
            Text(
              dialogue.feedback,
              style: TextStyle(
                fontSize: 12,
                height: 1.45,
                color: AppColors.textSecondary(context),
              ),
            ),
            if (!correct) ...[
              const Gap(6),
              Text(
                'Best reply: ${dialogue.replies[dialogue.bestIndex]}',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ],
            const Gap(6),
            Text(
              'Now say your reply aloud once. Keep the tone calm and clear.',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textMuted(context),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _replyPicked = null;
                });
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 28),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: AppColors.primaryText(),
              ),
              child: const Text('Try again'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _replyTile({
    required int index,
    required String text,
    required LessonDialogue dialogue,
    required int? picked,
  }) {
    final answered = picked != null;
    final isPicked = picked == index;
    final isBest = index == dialogue.bestIndex;
    final border = !answered
        ? AppColors.border(context)
        : isBest
            ? AppColors.successText()
            : isPicked
                ? AppColors.errorStrongText()
                : AppColors.border(context);
    return InkWell(
      onTap: answered
          ? null
          : () {
              setState(() {
                _replyPicked = index;
              });
            },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: border,
            width: answered && (isBest || isPicked) ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              answered && isBest
                  ? Icons.check_circle_outline_rounded
                  : answered && isPicked
                      ? Icons.cancel_outlined
                      : Icons.radio_button_unchecked,
              size: 16,
              color: answered && isBest
                  ? AppColors.successText()
                  : answered && isPicked
                      ? AppColors.errorStrongText()
                      : AppColors.textMuted(context),
            ),
            const Gap(8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _keyTermsCard() {
    final text = widget.lesson.content.toLowerCase();
    final found = <MapEntry<String, String>>[
      for (final entry in _keyTerms.entries)
        if (text.contains(entry.key)) entry,
    ];
    if (found.isEmpty) return null;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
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
              Icon(Icons.translate_rounded,
                  size: 16, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Key terms',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted(context),
                ),
              ),
            ],
          ),
          for (final entry in found) ...[
            const Gap(8),
            Text(
              entry.key[0].toUpperCase() + entry.key.substring(1),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary(context),
              ),
            ),
            const Gap(1),
            Text(
              entry.value,
              style: TextStyle(
                fontSize: 11,
                height: 1.35,
                color: AppColors.textSecondary(context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _confidenceCard() {
    final current = widget.lesson.confidenceRating;
    const labels = <int, String>{
      1: 'Not yet',
      2: 'With help',
      3: 'Yes, alone',
    };
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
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
              Icon(Icons.insights_rounded,
                  size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'How confident are you?',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Can you do this lesson on your own?',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in labels.entries)
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      widget.lesson.confidenceRating = entry.key;
                    });
                    TrainingProgressRepository.instance.save();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: current == entry.key
                        ? AppColors.onPrimary(context)
                        : AppColors.textPrimary(context),
                    backgroundColor: current == entry.key
                        ? AppColors.primaryText()
                        : Colors.transparent,
                    side: BorderSide(
                      color: current == entry.key
                          ? AppColors.primaryText()
                          : AppColors.border(context),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    minimumSize: const Size(0, 36),
                  ),
                  child: Text(entry.value),
                ),
            ],
          ),
          const Gap(6),
          Text(
            'Your rating is for your own planning. It does not change your score.',
            style: TextStyle(
              fontSize: 11,
              height: 1.35,
              color: AppColors.textMuted(context),
            ),
          ),
        ],
      ),
    );
  }

  String? _takeawayText() {
    final lines =
        ScriptPersonalization.resolve(widget.lesson.content).split('\n');
    final buffer = <String>[];
    var active = false;
    for (final line in lines) {
      final t = line.trim();
      if (t.startsWith('## ')) {
        active = t.toLowerCase().contains('key takeaway');
        continue;
      }
      if (active && t.isNotEmpty) buffer.add(t);
    }
    if (buffer.isEmpty) return null;
    return buffer.join(' ');
  }

  Widget? _explainCard() {
    final takeaway = _takeawayText();
    if (takeaway == null) return null;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.primaryWash(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary(context).withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.edit_note_rounded,
                  size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Say it in your own words',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryText(),
                ),
              ),
            ],
          ),
          const Gap(6),
          Text(
            'In one sentence, why does this lesson matter on a real customer call? Then compare with the model answer.',
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: AppColors.textSecondary(context),
            ),
          ),
          const Gap(6),
          TextButton(
            onPressed: () {
              setState(() {
                _explainRevealed = !_explainRevealed;
              });
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 28),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: AppColors.primaryText(),
            ),
            child: Text(
              _explainRevealed ? 'Hide model answer' : 'Show model answer',
            ),
          ),
          if (_explainRevealed) ...[
            const Gap(4),
            Text(
              takeaway,
              style: TextStyle(
                fontSize: 12,
                height: 1.45,
                color: AppColors.textPrimary(context),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget? _buildTheLine() {
    final steps = _skillStepsForCategory();
    if (steps == null || steps.length < 3) return null;
    final n = steps.length;
    final shuffled = [for (var i = 0; i < n; i++) (i + n ~/ 2) % n];
    final complete = _orderPicked.length == n;
    final isCorrect = complete &&
        _orderPicked.asMap().entries.every((e) => e.value == e.key);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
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
              Icon(Icons.touch_app_outlined,
                  size: 18, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Build the line',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            'Tap the parts in the correct order.',
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final i in shuffled)
                if (!_orderPicked.contains(i))
                  InkWell(
                    onTap: complete
                        ? null
                        : () {
                            setState(() {
                              _orderPicked.add(i);
                            });
                          },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.nextTint(context),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border(context)),
                      ),
                      child: Text(
                        steps[i],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
          if (_orderPicked.isNotEmpty) ...[
            const Gap(12),
            for (var pos = 0; pos < _orderPicked.length; pos++)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '${pos + 1}. ${steps[_orderPicked[pos]]}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ),
          ],
          if (complete) ...[
            const Gap(6),
            Text(
              isCorrect
                  ? 'Correct order. Say the full line aloud once.'
                  : 'Not the right order yet. Reset and try again.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isCorrect
                    ? AppColors.successText()
                    : AppColors.warningText(),
              ),
            ),
          ],
          if (_orderPicked.isNotEmpty) ...[
            const Gap(4),
            TextButton(
              onPressed: () {
                setState(() {
                  _orderPicked.clear();
                });
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 28),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: AppColors.primaryText(),
              ),
              child: const Text('Reset order'),
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _lineWidgets(String trimmed) {
    if (trimmed.startsWith('### ')) {
      return [
        const Gap(6),
        Text(
          trimmed.substring(4),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.35,
            color: AppColors.primaryText(),
          ),
        ),
        const Gap(6),
      ];
    }
    if (trimmed.startsWith('> ') ||
        trimmed.toLowerCase().startsWith('example:') ||
        trimmed.toLowerCase().startsWith('use case:') ||
        trimmed.toLowerCase().startsWith('weak:') ||
        trimmed.toLowerCase().startsWith('strong:')) {
      final body = trimmed.startsWith('> ') ? trimmed.substring(2) : trimmed;
      final isWeak = body.toLowerCase().startsWith('weak:');
      final isStrong = body.toLowerCase().startsWith('strong:');
      final speakText = body
          .replaceFirst(
            RegExp(
              r'^(example|use case|weak|strong):\s*',
              caseSensitive: false,
            ),
            '',
          )
          .trim();
      final emotion = widget.categoryName.toLowerCase().contains('empathy')
          ? 'empathetic'
          : widget.categoryName.toLowerCase().contains('escalat')
              ? 'firm'
              : 'professional';
      final showHear = speakText.isNotEmpty && !isWeak;
      return [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 6, bottom: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isWeak
                ? AppColors.card(context)
                : AppColors.nextTint(context),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isWeak
                  ? AppColors.border(context)
                  : AppColors.nextTint(context),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isWeak || isStrong)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    isWeak ? 'Weak' : 'Strong',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted(context),
                    ),
                  ),
                ),
              Text(
                isWeak || isStrong ? speakText : body,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: AppColors.primaryText(),
                ),
              ),
              if (showHear) ...[
                const Gap(8),
                TextButton.icon(
                  onPressed: () {
                    VoiceLinePlayer.instance.playText(
                      speakText,
                      emotion: emotion,
                    );
                  },
                  icon: const Icon(Icons.volume_up_outlined, size: 16),
                  label: const Text('Hear line'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primaryText(),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 28),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const Gap(2),
                Text(
                  'Hear it once, then say it back. Compare your pace and tone.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.35,
                    color: AppColors.textMuted(context),
                  ),
                ),
              ],
            ],
          ),
        ),
      ];
    }
    final numbered = RegExp(r'^(\d+)\.\s+(.+)$').firstMatch(trimmed);
    if (numbered != null) {
      final stepNumber = numbered.group(1)!;
      final stepText = numbered.group(2)!;
      return [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Text(
                  stepNumber,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText(),
                  ),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    stepText,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.45,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ];
    }
    if (trimmed.startsWith('- ')) {
      return [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 2),
                child: Text(
                  '•',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primaryText(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Text(
                  trimmed.substring(2),
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: AppColors.textPrimary(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ];
    }
    return [
      Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          trimmed,
          style: TextStyle(
            fontSize: 15,
            height: 1.55,
            color: AppColors.textSecondary(context),
          ),
        ),
      ),
    ];
  }

  List<String>? _skillStepsForCategory() {
    switch (widget.categoryName) {
      case 'Opening Spiel':
        return const [
          'Thank the customer',
          'Company name',
          'Your name',
          'Offer help',
        ];
      case 'Closing Spiel':
        return const [
          'Summarize next steps',
          'Anything else?',
          'Thank and sign off',
        ];
      case 'Empathy':
        return const [
          'Acknowledge the feeling',
          'Stay honest',
          'Clear next step',
        ];
      case 'Positive Scripting':
        return const [
          'Avoid flat no',
          'Offer an alternative',
          'Give a next step',
        ];
      case 'Active Listening':
        return const [
          'Hear fully',
          'Confirm the issue',
          'Use details already given',
        ];
      case 'Problem Identification':
        return const [
          'Gather facts',
          'Separate root cause',
          'Confirm before solving',
        ];
      case 'Solution Delivery':
        return const [
          'Explain clearly',
          'Simple steps',
          'Confirm resolution',
        ];
      case 'Communication Clarity':
        return const [
          'Simple words',
          'Short messages',
          'Concrete details',
        ];
      case 'Sector Knowledge':
        return const [
          'Sector basics',
          'Safe habits',
          'Escalate limits',
        ];
      case 'Pace & Speed':
        return const [
          'Calm steady pace',
          'Pause on key points',
          'Slow for numbers',
        ];
      case 'Pronunciation & Clarity':
        return const [
          'Finish each word',
          'Emphasize key info',
          'Steady volume',
        ];
      case 'Filler Word Usage':
        return const [
          'Notice fillers',
          'Use short pauses',
          'Prepared lines',
        ];
      case 'Tone & Inflection':
        return const [
          'Warm steady tone',
          'Match the situation',
          'Stay professional',
        ];
      default:
        return null;
    }
  }

  Widget? _skillStepStrip() {
    final steps = _skillStepsForCategory();
    if (steps == null || steps.isEmpty) return null;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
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
            'Skill steps',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textMuted(context),
            ),
          ),
          const Gap(10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < steps.length; i++) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.nextTint(context),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border(context)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primaryText(),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onPrimary(context),
                          ),
                        ),
                      ),
                      const Gap(8),
                      Text(
                        steps[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < steps.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: AppColors.textMuted(context),
                    ),
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _sectionKind(String? title) {
    final t = (title ?? '').toLowerCase();
    if (t.contains('learning objective') || t == 'objectives') {
      return 'objectives';
    }
    if (t.contains('required element')) return 'required';
    if (t.contains('key takeaway') || t == 'key takeaways') return 'takeaway';
    if (t.contains('sample script')) return 'sample';
    if (t.contains('weak vs strong') ||
        t.contains("do's and don't") ||
        t.contains('dos and dont')) {
      return 'contrast';
    }
    if (t.contains('use case')) return 'usecase';
    return 'body';
  }

  Widget _sectionCard({
    required String kind,
    required String? title,
    required List<Widget> body,
  }) {
    final Color bg;
    final Color border;
    final Color accent;
    final IconData icon;
    final String badge;

    switch (kind) {
      case 'objectives':
        bg = AppColors.primaryWash(context);
        border = AppColors.primary(context).withValues(alpha: 0.35);
        accent = AppColors.primaryText();
        icon = Icons.flag_outlined;
        badge = 'Objectives';
        break;
      case 'required':
        bg = AppColors.info(context).withValues(alpha: 0.12);
        border = AppColors.info(context).withValues(alpha: 0.35);
        accent = AppColors.info(context);
        icon = Icons.checklist_rtl_rounded;
        badge = 'Required elements';
        break;
      case 'takeaway':
        bg = AppColors.completeTint(context);
        border = AppColors.success(context).withValues(alpha: 0.35);
        accent = AppColors.successText();
        icon = Icons.lightbulb_outline;
        badge = 'Key takeaway';
        break;
      case 'sample':
        bg = AppColors.nextTint(context);
        border = AppColors.border(context);
        accent = AppColors.primaryText();
        icon = Icons.record_voice_over_outlined;
        badge = 'Sample script';
        break;
      case 'contrast':
        bg = AppColors.warningWash(context);
        border = AppColors.warning(context).withValues(alpha: 0.35);
        accent = AppColors.warningText();
        icon = Icons.compare_arrows_rounded;
        badge = 'Compare';
        break;
      case 'usecase':
        bg = AppColors.secondaryWash(context);
        border = AppColors.border(context);
        accent = AppColors.secondaryText();
        icon = Icons.work_outline_rounded;
        badge = 'Use case';
        break;
      default:
        bg = AppColors.card(context);
        border = AppColors.border(context);
        accent = AppColors.primaryText();
        icon = Icons.article_outlined;
        badge = 'Lesson';
    }

    final showBadge = kind != 'body';
    final displayTitle = title ?? '';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: border),
                ),
                child: Icon(icon, size: 18, color: accent),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showBadge)
                      Text(
                        badge,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                          color: accent,
                        ),
                      ),
                    if (displayTitle.isNotEmpty &&
                        displayTitle.toLowerCase() != badge.toLowerCase())
                      Text(
                        displayTitle,
                        style: TextStyle(
                          fontSize: showBadge ? 15 : 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                    if (displayTitle.isNotEmpty &&
                        displayTitle.toLowerCase() == badge.toLowerCase())
                      Text(
                        displayTitle,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (body.isNotEmpty) ...[
            const Gap(10),
            ...body,
          ],
        ],
      ),
    );
  }

  static const _railKinds = {'objectives', 'required', 'takeaway'};
  static const _mainKinds = {'body', 'sample', 'contrast', 'usecase'};

  List<MapEntry<String, Widget>> _parseSectionEntries(String content) {
    final lines = ScriptPersonalization.resolve(content).split('\n');
    final entries = <MapEntry<String, Widget>>[];
    String? sectionTitle;
    final sectionBody = <Widget>[];
    final sectionBullets = <String>[];

    void flushSection() {
      if (sectionTitle == null && sectionBody.isEmpty) return;
      final kind = _sectionKind(sectionTitle);
      if (kind == 'required' && sectionBullets.isNotEmpty) {
        entries.add(
          MapEntry(
            kind,
            _RequiredElementsCard(
              title: sectionTitle ?? 'Required elements',
              bullets: List<String>.from(sectionBullets),
              intro: List<Widget>.from(sectionBody),
            ),
          ),
        );
      } else {
        entries.add(
          MapEntry(
            kind,
            _sectionCard(
              kind: kind,
              title: sectionTitle,
              body: List<Widget>.from(sectionBody),
            ),
          ),
        );
      }
      sectionTitle = null;
      sectionBody.clear();
      sectionBullets.clear();
    }

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.startsWith('## ')) {
        flushSection();
        sectionTitle = trimmed.substring(3);
        continue;
      }
      if (trimmed.startsWith('### ')) {
        final sub = trimmed.substring(4).trim();
        final subKind = _sectionKind(sub);
        if (subKind == 'sample' ||
            subKind == 'contrast' ||
            subKind == 'usecase') {
          flushSection();
          sectionTitle = sub;
          continue;
        }
      }
      if (_sectionKind(sectionTitle) == 'required' &&
          trimmed.startsWith('- ')) {
        sectionBullets.add(trimmed.substring(2).trim());
        continue;
      }
      sectionBody.addAll(_lineWidgets(trimmed));
    }
    flushSection();
    return entries;
  }

  Map<String, String> _categorySourceMeta(String name) {
    const units = <String, String>{
      'Opening Spiel':
          'ICT313366 E1 (Opening spiel, call flow step 1); ICT313365 E1 (clarity, conciseness, coherence)',
      'Closing Spiel':
          'ICT313366 E1 (Closing spiel, confirm satisfaction); ICT313365 E1 (clarity, conciseness, coherence)',
      'Positive Scripting':
          'ICT313367 E2 (constructive communication in difficult conversations); ICT313365 E1',
      'Empathy':
          'ICT313367 E1 (empathize / acknowledge); ICT313367 E2 (manage difficult conversations)',
      'Active Listening':
          'ICT313365 E2 (listen and comprehend); ICT313367 E2 (active listening method); ICT313366 E2 (paraphrase)',
      'Problem Identification':
          'ICT313366 E2 (identify need; clarify or confirm by paraphrasing); concern types in range',
      'Solution Delivery':
          'ICT313366 E1 (resolve or address need); ICT313366 E3 (provide information and directions)',
      'Communication Clarity':
          'ICT313365 E1 (3 C\'s: clarity, conciseness, coherence); ICT311203 (chat path support)',
      'Sector Knowledge':
          'ICT313366 E2 / E3 (concern types; direct to correct support path)',
      'Pace & Speed': 'ICT313365 E1 (clear oral expression)',
      'Pronunciation & Clarity':
          'ICT313365 E1 range (pronunciation as communication proficiency)',
      'Filler Word Usage': 'ICT313365 E1 (concise professional expression)',
      'Tone & Inflection':
          'ICT313365 E1 (clear expression); ICT313367 E2 themes (avoid stress spiral)',
    };
    const formation = <String, String>{
      'Opening Spiel':
          'From ICT313366 E1 range Opening spiel and ICT313365 E1 3 C\'s → objectives for flow step 1 and a clear short open → required elements (thanks, company, name, offer help) → original Trainix Support lines and quizzes. Industry guides confirm greeting structure pattern only.',
      'Closing Spiel':
          'From ICT313366 E1 range Closing spiel and Confirm customer satisfaction, plus ICT313365 E1 3 C\'s → objectives for last flow step and satisfaction check → required elements (summary, further help, sign-off) → original close lines and quizzes. Industry guides confirm wrap-up structure pattern only.',
      'Positive Scripting':
          'From ICT313367 E2 constructive communication under difficult conversations → rewrite drills with a workable next step → original TRAINIX lines. Soft-skill guides used for reframe pattern only.',
      'Empathy':
          'From ICT313367 E1 acknowledge feelings by purpose of call, and ICT313367 E2 manage difficult conversations (diffuse with listening, facts, reasoning, constructive wording) → original empathy and difficult-conversation lines. Industry guides used for empathy-before-solution pattern only.',
      'Active Listening':
          'From ICT313365 E2 listen/comprehend, ICT313366 E2 paraphrase, and ICT313367 E2 active listening method → confirm understanding and use given details → original paraphrase lines. Practice guides used for confirm-before-solve pattern only.',
      'Problem Identification':
          'From ICT313366 E2 identify need and clarify or confirm by paraphrasing, plus concern types in range → confirm root issue before solving → original confirmation lines and quizzes.',
      'Solution Delivery':
          'From ICT313366 E1 resolve/address need and ICT313366 E3 provide information and directions → clear steps, limits, and resolution check → original solution lines.',
      'Communication Clarity':
          'From ICT313365 E1 3 C\'s (and ICT311203 for chat path) → short concrete messages → original chat and spoken lines.',
      'Sector Knowledge':
          'From ICT313366 E2/E3 concern types and correct support path → sector-safe habits (identity, privacy, limits) → original sector practice lines. Not a client product knowledge base.',
      'Pace & Speed':
          'From ICT313365 E1 clear oral expression → calm steady pace → original pace practice lines.',
      'Pronunciation & Clarity':
          'From ICT313365 E1 range pronunciation → enunciate key details → original clarity practice lines.',
      'Filler Word Usage':
          'From ICT313365 E1 concise expression → reduce fillers → original clean-pause practice lines.',
      'Tone & Inflection':
          'From ICT313365 E1 and ICT313367 E2 stress-avoidance themes → warm steady tone → original tone practice lines.',
    };
    const expansion = <String, List<String>>{
      'Opening Spiel': [
        'Hiver – call center scripts (pattern)|https://hiverhq.com/blog/call-center-scripts',
        'JustCall – greeting script patterns|https://justcall.io/blog/receptionist-greeting-scripts.html',
        'Flyfone – script examples (pattern)|https://flyfone.com/call-center-script-examples-templates-for-better-calls/',
      ],
      'Closing Spiel': [
        'Hiver – call center scripts (pattern)|https://hiverhq.com/blog/call-center-scripts',
        'Flyfone – script examples (pattern)|https://flyfone.com/call-center-script-examples-templates-for-better-calls/',
        'JustCall – greeting and close patterns|https://justcall.io/blog/receptionist-greeting-scripts.html',
      ],
      'Positive Scripting': [
        'Bridgeforce – training for performance language (pattern)|https://bridgeforce.com/insights/build-call-center-training-for-high-performance-customer-satisfaction/',
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
      ],
      'Empathy': [
        'CGS Nexus – empathy training in contact centers (pattern)|https://cgsnexus.com/en/blog/training-for-empathy-in-contact-centers',
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
      ],
      'Active Listening': [
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
        'CGS Nexus – empathy and engagement (pattern)|https://cgsnexus.com/en/blog/training-for-empathy-in-contact-centers',
      ],
      'Problem Identification': [
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
        'Verequest – training outcomes (pattern)|https://www.verequest.com/post/call-center-training-guide',
      ],
      'Solution Delivery': [
        'Bridgeforce – high-performance training design (pattern)|https://bridgeforce.com/insights/build-call-center-training-for-high-performance-customer-satisfaction/',
        'Verequest – training outcomes (pattern)|https://www.verequest.com/post/call-center-training-guide',
      ],
      'Communication Clarity': [
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
      ],
      'Sector Knowledge': [
        'Bridgeforce – training design (pattern)|https://bridgeforce.com/insights/build-call-center-training-for-high-performance-customer-satisfaction/',
        'TapTalent – call center training structure (pattern)|https://taptalent.ai/glossary/call-center-training/',
      ],
      'Pace & Speed': [
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
      ],
      'Pronunciation & Clarity': [
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
      ],
      'Filler Word Usage': [
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
        'Globalify – customer service training guide (pattern)|https://globalify.com/blog/customer-service-training-guide',
      ],
      'Tone & Inflection': [
        'CGS Nexus – empathy and tone in contact centers (pattern)|https://cgsnexus.com/en/blog/training-for-empathy-in-contact-centers',
        'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
      ],
    };
    final links = expansion[name] ??
        const [
          'Hiver – call center scripts (pattern)|https://hiverhq.com/blog/call-center-scripts',
          'JustCall – agent training practices (pattern)|https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
        ];
    return {
      'units': units[name] ?? 'ICT313365, ICT313366, ICT313367',
      'standard': 'TESDA TR Contact Center Services NC II',
      'standardUrl':
          'https://www.tesda.gov.ph/Downloadables/TR%20Contact%20Center%20Services%20NC%20II.pdf',
      'formation': formation[name] ??
          'TESDA competency outcomes → measurable objectives → original TRAINIX instruction and practice. Industry guides used as pattern references only.',
      'link0Label': links[0].split('|').first,
      'link0Url': links[0].split('|').last,
      'link1Label': links.length > 1 ? links[1].split('|').first : '',
      'link1Url': links.length > 1 ? links[1].split('|').last : '',
      'link2Label': links.length > 2 ? links[2].split('|').first : '',
      'link2Url': links.length > 2 ? links[2].split('|').last : '',
    };
  }

  Widget _sourcesCard() {
    final meta = _categorySourceMeta(widget.categoryName);
    final taggedCriteria = <String>{};
    for (final a in widget.lesson.assessments) {
      for (final q in a.quizQuestions ?? const <QuizQuestion>[]) {
        taggedCriteria.addAll(q.criterionIds);
      }
    }
    final criteria = taggedCriteria.isEmpty
        ? criteriaForElementIds(lessonElementIds(widget.lesson))
        : criteriaForCriterionIds(taggedCriteria.toList());
    final linkStyle = TextStyle(
      fontSize: 11,
      height: 1.35,
      color: AppColors.primaryText(),
    );
    final bodyStyle = TextStyle(
      fontSize: 12,
      height: 1.4,
      color: AppColors.textSecondary(context),
    );
    final mutedStyle = TextStyle(
      fontSize: 11,
      height: 1.4,
      color: AppColors.textMuted(context),
    );
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.menu_book_outlined,
                  size: 16, color: AppColors.primaryText()),
              const Gap(8),
              Text(
                'Sources and how this lesson was formed',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ],
          ),
          const Gap(8),
          Text('1. Competency standard (what must be achieved)', style: mutedStyle),
          const Gap(2),
          Text(
            'Primary standard: ' + (meta['standard'] ?? ''),
            style: bodyStyle,
          ),
          const Gap(2),
          Text(
            'Units and elements: ' + (meta['units'] ?? ''),
            style: bodyStyle,
          ),
          if (criteria.isNotEmpty) ...[
            const Gap(4),
            Text(
              'Performance criteria for the Elements this lesson checks:',
              style: mutedStyle,
            ),
            for (final c in criteria) ...[
              const Gap(2),
              Text('${c.id}  ${c.text}', style: bodyStyle),
            ],
          ],
          const Gap(4),
          SelectableText(meta['standardUrl']!, style: linkStyle),
          const Gap(10),
          Text('2. How the lesson content was written', style: mutedStyle),
          const Gap(2),
          Text(meta['formation'] ?? '', style: bodyStyle),
          const Gap(4),
          Text(
            'TESDA supplies units, elements, performance criteria, and range items. Lesson text, sample scripts, and assessments are original TRAINIX materials (not copied from third-party courses). Practice scores are not official NC II certification.',
            style: mutedStyle,
          ),
          const Gap(10),
          Text('3. Industry pattern references (lesson expansion)', style: mutedStyle),
          const Gap(2),
          Text(
            'Public guides used when expanding TESDA elements into short lessons. Pattern only. Full list in TRAINIX Lesson Sources.',
            style: mutedStyle,
          ),
          if ((meta['link0Label'] ?? '').isNotEmpty) ...[
            const Gap(6),
            Text(meta['link0Label']!, style: bodyStyle),
            SelectableText(meta['link0Url']!, style: linkStyle),
          ],
          if ((meta['link1Label'] ?? '').isNotEmpty) ...[
            const Gap(6),
            Text(meta['link1Label']!, style: bodyStyle),
            SelectableText(meta['link1Url']!, style: linkStyle),
          ],
          if ((meta['link2Label'] ?? '').isNotEmpty) ...[
            const Gap(6),
            Text(meta['link2Label']!, style: bodyStyle),
            SelectableText(meta['link2Url']!, style: linkStyle),
          ],
        ],
      ),
    );
  }

  Widget _howToUseBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.menu_book_outlined,
              color: AppColors.primaryText(), size: 18),
          const Gap(10),
          Expanded(
            child: Text(
              'Left column holds objectives, key terms, required elements, takeaways, and sources. Main column holds the lesson, then the practice cards: build the line, customer reply, say it in your own words, and quick recall.',
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: AppColors.textSecondary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> buildContent(
    String content, {
    required Set<String> kinds,
    bool includeBanner = false,
  }) {
    final entries = _parseSectionEntries(content);
    final widgets = <Widget>[
      for (final e in entries)
        if (kinds.contains(e.key)) e.value,
    ];
    if (widgets.isEmpty && !includeBanner) return widgets;
    return [
      if (includeBanner) _howToUseBanner(),
      ...widgets,
    ];
  }

  Lesson? _nextLesson() {
    final categoryData = trainingData[widget.categoryName];
    if (categoryData == null) return null;
    final lessons = categoryData.lessons;
    final idx = lessons.indexWhere((l) => l.id == widget.lesson.id);
    if (idx < 0 || idx >= lessons.length - 1) return null;
    final next = lessons[idx + 1];
    if (!next.isUnlocked && !widget.lesson.isCompleted) return null;
    return next;
  }

  Future<void> _openNextLesson() async {
    final next = _nextLesson();
    if (next == null) {
      Navigator.of(context).pop(true);
      return;
    }
    // Return next lesson to category screen so grid can refresh, then open it.
    Navigator.of(context).pop(next);
  }

  Future<void> _startAssessment() async {
    if (widget.lesson.assessments.isEmpty) return;

    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CombinedAssessmentScreen(
          categoryName: widget.categoryName,
          lesson: widget.lesson,
          items: widget.lesson.assessments,
        ),
      ),
    );

    if (result == true) {
      setState(() {});
    }
  }

  void _debugFinishLesson() {
    final categoryData = trainingData[widget.categoryName];
    if (categoryData == null) return;
    categoryData.markLessonCompleted(widget.lesson.id);
    for (final a in widget.lesson.assessments) {
      a.isCompleted = true;
      a.isPassed = true;
    }
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("DEBUG: Lesson assessment auto-finished")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDone = widget.lesson.isCompleted;
    final hasAssessment = widget.lesson.assessments.isNotEmpty;

    final score = widget.lesson.lastScorePercent;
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
          'Lesson ${widget.lesson.order} · ${widget.lesson.title}',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 980;
          final header = Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
            decoration: BoxDecoration(
              color: AppColors.nextTint(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.card(context),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border(context)),
                  ),
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: AppColors.primaryText(),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.lesson.title,
                        style: TextStyle(
                          color: AppColors.textPrimary(context),
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const Gap(2),
                      Text(
                        isDone
                            ? (score != null
                                ? 'Completed · Last score $score%'
                                : 'Completed')
                            : 'Use the side panel for goals and sources. Main column is the lesson.',
                        style: TextStyle(
                          color: AppColors.textMuted(context),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );

          final rail = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_skillStepStrip() != null) ...[
                _skillStepStrip()!,
                const Gap(4),
              ],
              if (_keyTermsCard() != null) _keyTermsCard()!,
              ...buildContent(
                widget.lesson.content,
                kinds: _railKinds,
              ),
              _sourcesCard(),
            ],
          );

          final mainColumn = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...buildContent(
                widget.lesson.content,
                kinds: _mainKinds,
                includeBanner: true,
              ),
              const Gap(6),
              if (_buildTheLine() != null) _buildTheLine()!,
              const Gap(4),
              if (_dialogueCard() != null) _dialogueCard()!,
              const Gap(4),
              if (_explainCard() != null) _explainCard()!,
              const Gap(6),
              if (_recallPanel() != null) _recallPanel()!,
              const Gap(8),
              if (isDone) ...[
                _confidenceCard(),
                const Gap(8),
              ],
              if (hasAssessment) ...[
                Align(
                  alignment: Alignment.center,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone
                              ? AppColors.borderStrong(context)
                              : AppColors.primaryText(),
                          foregroundColor: AppColors.onPrimary(context),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: isDone ? null : _startAssessment,
                        child: Text(
                          isDone
                              ? (score != null
                                  ? 'Assessment Passed ($score%)'
                                  : 'Assessment Passed')
                              : 'Start Assessment',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );

          final footer = <Widget>[
            if (hasAssessment && isDone) ...[
              const Gap(12),
              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: OutlinedButton(
                      onPressed: _startAssessment,
                      child: const Text('Retake Assessment (optional)'),
                    ),
                  ),
                ),
              ),
              const Gap(10),
              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _nextLesson() != null
                            ? AppColors.primaryText()
                            : AppColors.secondaryText(),
                        foregroundColor: AppColors.onPrimary(context),
                      ),
                      onPressed: _nextLesson() != null
                          ? _openNextLesson
                          : () => Navigator.of(context).maybePop(),
                      child: Text(
                        _nextLesson() != null
                            ? 'Continue to next lesson'
                            : 'Back to category',
                      ),
                    ),
                  ),
                ),
              ),
            ],
            if (!hasAssessment)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'No assessment available for this lesson yet.',
                  style: TextStyle(color: AppColors.textMuted(context)),
                ),
              ),
            if (TrainixDebug.unlocked) ...[
              const Gap(12),
              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 42,
                    child: OutlinedButton(
                      onPressed: isDone ? null : _debugFinishLesson,
                      child: const Text('DEBUG: Auto-finish this lesson'),
                    ),
                  ),
                ),
              ),
            ],
          ];

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: wide ? 1180 : 760),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header,
                    const Gap(16),
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: 340, child: rail),
                          const Gap(20),
                          Expanded(child: mainColumn),
                        ],
                      )
                    else ...[
                      rail,
                      const Gap(8),
                      mainColumn,
                    ],
                    ...footer,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RequiredElementsCard extends StatefulWidget {
  final String title;
  final List<String> bullets;
  final List<Widget> intro;

  const _RequiredElementsCard({
    required this.title,
    required this.bullets,
    this.intro = const [],
  });

  @override
  State<_RequiredElementsCard> createState() => _RequiredElementsCardState();
}

class _RequiredElementsCardState extends State<_RequiredElementsCard> {
  final Set<int> _ticked = <int>{};

  void _toggle(int index) {
    setState(() {
      if (!_ticked.add(index)) _ticked.remove(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.bullets.length;
    final done = _ticked.length;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.info(context).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.info(context).withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.info(context).withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(
                  Icons.checklist_rtl_rounded,
                  size: 18,
                  color: AppColors.info(context),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Required elements',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                        color: AppColors.info(context),
                      ),
                    ),
                    Text(
                      widget.title.toLowerCase() == 'required elements'
                          ? 'Tick each part as you rehearse'
                          : widget.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$done of $total',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted(context),
                ),
              ),
            ],
          ),
          ...widget.intro,
          for (var i = 0; i < total; i++) ...[
            const Gap(6),
            InkWell(
              onTap: () => _toggle(i),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      _ticked.contains(i)
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      size: 18,
                      color: _ticked.contains(i)
                          ? AppColors.successText()
                          : AppColors.textMuted(context),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Text(
                        widget.bullets[i],
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: AppColors.textPrimary(context),
                          decoration: _ticked.contains(i)
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
