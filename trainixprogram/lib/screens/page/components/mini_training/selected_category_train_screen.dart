import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:trainixprogram/components/layout/content_bounds.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/models/trainix_debug.dart';
import 'package:trainixprogram/models/training/training_categories.dart';
import 'package:trainixprogram/models/training/element_tags.dart';
import 'package:trainixprogram/models/training/notifications/training_notification.dart';
import 'package:trainixprogram/screens/page/components/mini_training/category_final_assessment_screen.dart';
import 'package:trainixprogram/screens/page/components/mini_training/selected_training_module.dart';
import 'package:trainixprogram/widgets/training_tag_chip.dart';

class CategoryTrain extends StatefulWidget {
  final String categoryChosen;
  final String categoryDescription;

  const CategoryTrain({
    super.key,
    required this.categoryChosen,
    required this.categoryDescription,
  });

  @override
  State<CategoryTrain> createState() => _CategoryTrainState();
}

class _CategoryTrainState extends State<CategoryTrain> {
  void _refresh() {
    setState(() {
      trainingData[widget.categoryChosen]?.refreshLessonLocks();
    });
  }

  Widget _statusChip(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }

  List<String> _categoryUnits() {
    final data = trainingData[widget.categoryChosen];
    if (data == null) return const [];
    final units = <String>{
      for (final id in categoryElementIds(data)) elementUnit(id),
    };
    final list = units.toList()..sort();
    return list;
  }

  Map<String, String> _categoryOverview(String name) {
    const data = <String, Map<String, String>>{
      'Opening Spiel': {
        'focus': 'Start every customer interaction with a complete professional greeting as call flow step 1.',
        'goal': 'After this module, deliver a complete opening (thanks, company, name, offer help) that is clear, concise, and coherent.',
        'units':
            'ICT313366 E1 (Opening spiel, call flow step 1); ICT313365 E1 (3 C\'s)',
        'formation':
            'From ICT313366 E1 Opening spiel and ICT313365 E1 3 C\'s → flow step 1 objectives → required elements → original Trainix Support lines and quizzes. Industry guides: greeting structure pattern only.',
        'youLearn': 'What an opening is, where it sits in the call flow, the four-part formula, delivery, and common mistakes.',
        'practice': 'Quiz, typing the open line, and voice practice.',
      },
      'Closing Spiel': {
        'focus': 'End the call as the last flow step with summary, satisfaction check, and polite sign-off.',
        'goal': 'After this module, close with summary, confirm satisfaction or further help, and professional sign-off.',
        'units':
            'ICT313366 E1 (Closing spiel, confirm satisfaction); ICT313365 E1 (3 C\'s)',
        'formation':
            'From ICT313366 E1 Closing spiel and Confirm customer satisfaction, plus ICT313365 E1 3 C\'s → last-step objectives → required elements → original close lines and quizzes. Industry guides: wrap-up pattern only.',
        'youLearn': 'Where closing sits in the call flow, structure, complete close lines, and mistakes to avoid.',
        'practice': 'Quiz, typing, and voice practice on closing lines.',
      },
      'Positive Scripting': {
        'focus': 'Replace blunt refusals with constructive language and a workable next step.',
        'goal': 'After this module, reframe limits with a constructive next step.',
        'units': 'ICT313367 E2 (constructive communication); ICT313365 E1',
        'formation':
            'From ICT313367 E2 constructive communication in difficult conversations → rewrite drills → original TRAINIX lines. Soft-skill guides: reframe pattern only.',
        'youLearn': 'Positive phrasing, rewriting negative lines, and hard-moment language.',
        'practice': 'Quiz, typing positive lines, and voice practice.',
      },
      'Empathy': {
        'focus':
            'Acknowledge the customer feeling and manage difficult conversations without empty promises.',
        'goal':
            'After this module, acknowledge impact, stay honest, and diffuse difficult moments with constructive next steps.',
        'units':
            'ICT313367 E1 (empathize); ICT313367 E2 (manage difficult conversations)',
        'formation':
            'From ICT313367 E1 acknowledge by purpose of call and ICT313367 E2 difficult conversations (listen, facts, reasoning, constructive wording) → original empathy and difficult-conversation lines.',
        'youLearn':
            'What empathy is, useful phrases, no overpromising, and difficult-conversation methods.',
        'practice': 'Quiz, typing empathy lines, and voice practice.',
      },
      'Active Listening': {
        'focus': 'Confirm understanding and use details the customer already gave.',
        'goal': 'After this module, confirm the issue and avoid re-asking known facts.',
        'units':
            'ICT313365 E2 (listen/comprehend); ICT313366 E2 (paraphrase); ICT313367 E2 (active listening method)',
        'formation':
            'From ICT313365 E2, ICT313366 E2 paraphrase, and ICT313367 E2 active listening → confirm understanding → original paraphrase lines.',
        'youLearn': 'Listening behaviors, confirmation techniques, and common mistakes.',
        'practice': 'Quiz, typing confirmation lines, and voice practice.',
      },
      'Problem Identification': {
        'focus': 'Find the real issue and confirm it by paraphrasing before solving.',
        'goal': 'After this module, paraphrase or confirm the root issue before troubleshooting.',
        'units':
            'ICT313366 E2 (identify need; clarify or confirm by paraphrasing)',
        'formation':
            'From ICT313366 E2 identify need and paraphrase, plus concern types in range → confirm before solve → original confirmation lines and quizzes.',
        'youLearn': 'Root cause vs symptoms, paraphrasing, concern types, and confirmation.',
        'practice': 'Quiz and typing confirmation lines.',
      },
      'Solution Delivery': {
        'focus': 'Explain the fix in clear steps and direct the customer accurately.',
        'goal': 'After this module, deliver clear steps, respect limits, and confirm resolution.',
        'units':
            'ICT313366 E1 (resolve or address need); ICT313366 E3 (provide information and directions)',
        'formation':
            'From ICT313366 E1 resolve and ICT313366 E3 provide information/directions → clear steps and path → original solution lines.',
        'youLearn': 'Clear explanations, simple steps, limits, and resolution checks.',
        'practice': 'Quiz and typing solution lines.',
      },
      'Communication Clarity': {
        'focus': 'Use simple, concrete language in chat and speech.',
        'goal': 'After this module, write short concrete messages without vague timelines.',
        'units': 'ICT313365 E1 (3 C\'s); ICT311203 (chat path support)',
        'formation':
            'From ICT313365 E1 3 C\'s and ICT311203 chat path → short concrete messages → original chat and spoken lines.',
        'youLearn': 'Clear messages, chat habits, and avoiding vague words.',
        'practice': 'Quiz and typing clear messages.',
      },
      'Sector Knowledge': {
        'focus': 'Apply sector-safe habits for Finance, Tech, Healthcare, and Telco.',
        'goal': 'After this module, use sector-safe verification and escalate when needed.',
        'units': 'ICT313366 E2 / E3 (concern types; correct support path)',
        'formation':
            'From ICT313366 E2/E3 concern types and correct path → sector-safe habits → original sector practice lines. Not a client product KB.',
        'youLearn': 'Sector basics, identity and privacy habits, and when to escalate.',
        'practice': 'Quiz, typing, and voice practice on sector-safe lines.',
      },
      'Pace & Speed': {
        'focus': 'Speak at a calm steady pace that is easy to follow.',
        'goal': 'After this module, use a calm steady pace and slow on key details.',
        'units': 'ICT313365 E1 (clear oral expression)',
        'formation':
            'From ICT313365 E1 clear oral expression → calm steady pace → original pace practice lines.',
        'youLearn': 'Why pace matters and how to control it on key details.',
        'practice': 'Quiz and voice practice at a steady pace.',
      },
      'Pronunciation & Clarity': {
        'focus': 'Make important words and numbers clear the first time.',
        'goal': 'After this module, enunciate key words and numbers clearly.',
        'units': 'ICT313365 E1 range (pronunciation)',
        'formation':
            'From ICT313365 E1 pronunciation range → enunciate key details → original clarity practice lines.',
        'youLearn': 'Clarity habits and emphasizing key information.',
        'practice': 'Quiz and voice practice with clear enunciation.',
      },
      'Filler Word Usage': {
        'focus': 'Reduce fillers that make speech sound unsure.',
        'goal': 'After this module, replace excess fillers with pauses or clean lines.',
        'units': 'ICT313365 E1 (concise professional expression)',
        'formation':
            'From ICT313365 E1 concise expression → reduce fillers → original clean-pause practice lines.',
        'youLearn': 'Common fillers and how to replace them with pauses or clean lines.',
        'practice': 'Quiz and voice practice with cleaner delivery.',
      },
      'Tone & Inflection': {
        'focus': 'Keep a warm, steady, professional tone.',
        'goal': 'After this module, keep professional tone matched to the situation.',
        'units':
            'ICT313365 E1 (clear expression); ICT313367 E2 themes (avoid stress spiral)',
        'formation':
            'From ICT313365 E1 and ICT313367 E2 stress-avoidance themes → warm steady tone → original tone practice lines.',
        'youLearn': 'What tone is and how to match it to the situation.',
        'practice': 'Quiz and voice practice with professional tone.',
      },
    };
    return data[name] ??
        {
          'focus': 'Build a core Call Center skill through short lessons and practice.',
          'goal': 'After this module, demonstrate the skill in assessment practice.',
          'units': 'ICT313365, ICT313366, ICT313367',
          'youLearn': 'Concept, examples, and common mistakes for this skill.',
          'practice': 'Quiz and hands-on practice where available.',
        };
  }

  Widget _categoryInfoCard({
    required int lessonCount,
    required int completedCount,
    required bool categoryCompleted,
  }) {
    final overview = _categoryOverview(widget.categoryChosen);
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
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryWash(context),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primary(context).withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  Icons.school_outlined,
                  color: AppColors.primaryText(),
                  size: 22,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.categoryChosen,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    const Gap(2),
                    Text(
                      widget.categoryDescription.isEmpty
                          ? 'Mini Training module'
                          : widget.categoryDescription,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: AppColors.textMuted(context),
                      ),
                    ),
                  ],
                ),
              ),
              _statusChip(
                categoryCompleted ? 'Completed' : 'In progress',
                categoryCompleted
                    ? AppColors.completeTint(context)
                    : AppColors.nextTint(context),
                categoryCompleted
                    ? AppColors.successText()
                    : AppColors.primaryText(),
              ),
            ],
          ),
          const Gap(14),
          _infoRow(
            Icons.center_focus_strong_outlined,
            'Focus',
            overview['focus']!,
          ),
          const Gap(8),
          _infoRow(
            Icons.flag_outlined,
            'Module goal',
            overview['goal'] ?? overview['focus']!,
          ),
          const Gap(8),
          _infoRow(
            Icons.list_alt_rounded,
            'What you will learn',
            overview['youLearn']!,
          ),
          const Gap(8),
          _infoRow(
            Icons.fitness_center_outlined,
            'Practice types',
            overview['practice']!,
          ),
          const Gap(10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sources and how this module was formed',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                const Gap(6),
                Text(
                  '1. Competency standard',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted(context),
                  ),
                ),
                Text(
                  'Call Center training. Primary standard: TESDA TR Contact Center Services NC II',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                Text(
                  'Units and elements: ' +
                      (overview['units'] ??
                          'ICT313365, ICT313366, ICT313367'),
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                const Gap(6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final unit in _categoryUnits())
                      TrainingTagChip(
                        label: unit,
                        icon: Icons.workspace_premium_outlined,
                      ),
                  ],
                ),
                SelectableText(
                  'https://www.tesda.gov.ph/Downloadables/TR%20Contact%20Center%20Services%20NC%20II.pdf',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryText(),
                  ),
                ),
                const Gap(8),
                Text(
                  '2. How lesson content was written',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted(context),
                  ),
                ),
                Text(
                  overview['formation'] ??
                      'TESDA supplies units, elements, performance criteria, and range items. TRAINIX writes original objectives, explanations, sample scripts, and assessments using backward design from those elements. Industry guides confirm professional patterns only. Practice scores are not official NC II certification.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                const Gap(8),
                Text(
                  '3. Industry and design pattern references',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted(context),
                  ),
                ),
                Text(
                  'Hiver call center scripts (pattern)',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                SelectableText(
                  'https://hiverhq.com/blog/call-center-scripts',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryText(),
                  ),
                ),
                const Gap(4),
                Text(
                  'JustCall agent training practice emphasis (pattern)',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                SelectableText(
                  'https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryText(),
                  ),
                ),
                const Gap(4),
                Text(
                  'Training module design: objectives to practice (pattern)',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                SelectableText(
                  'https://elearninginfographics.com/training-module/',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryText(),
                  ),
                ),
              ],
            ),
          ),
          const Gap(12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _statusChip(
                '$lessonCount lessons',
                AppColors.chipBg(context),
                AppColors.textPrimary(context),
              ),
              _statusChip(
                '$completedCount done',
                AppColors.chipBg(context),
                AppColors.textPrimary(context),
              ),
              _statusChip(
                'Category final after lessons',
                AppColors.chipBg(context),
                AppColors.textMuted(context),
              ),
            ],
          ),
          const Gap(10),
          Text(
            'Complete lessons in order. After all lessons, take the category final to unlock the next module.',
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: AppColors.textSecondary(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String body) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.primaryText()),
        const Gap(8),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                TextSpan(
                  text: body,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String? _nextCategoryName() {
    final currentIndex = categories.indexWhere(
      (c) => c.name == widget.categoryChosen,
    );
    if (currentIndex == -1 || currentIndex >= categories.length - 1) {
      return null;
    }
    return categories[currentIndex + 1].name;
  }

  Future<void> _goToNextCategory() async {
    final nextName = _nextCategoryName();
    if (nextName == null) {
      Navigator.of(context).maybePop();
      return;
    }
    final nextCat = categories.where((c) => c.name == nextName).toList();
    final description = nextCat.isNotEmpty ? nextCat.first.sub : '';
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => CategoryTrain(
          categoryChosen: nextName,
          categoryDescription: description,
        ),
      ),
    );
  }

  Future<void> _openFinalAssessment() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            CategoryFinalAssessmentScreen(categoryName: widget.categoryChosen),
      ),
    );
    _refresh();
    if (!mounted) return;
    if (result is Map && result['nextCategory'] is String) {
      final nextName = result['nextCategory'] as String;
      final nextCat = categories.where((c) => c.name == nextName).toList();
      final description = nextCat.isNotEmpty ? nextCat.first.sub : '';
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CategoryTrain(
            categoryChosen: nextName,
            categoryDescription: description,
          ),
        ),
      );
    }
  }

  void _debugFinishAllLessons() {
    final categoryData = trainingData[widget.categoryChosen];
    if (categoryData == null) return;

    for (final lesson in categoryData.lessons) {
      lesson.isCompleted = true;
      lesson.isUnlocked = true;
      for (final a in lesson.assessments) {
        a.isCompleted = true;
        a.isPassed = true;
      }
    }
    categoryData.refreshLessonLocks();
    _refresh();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("DEBUG: All lesson assessments finished")),
    );
  }

  void _debugClearCategory() {
    final categoryData = trainingData[widget.categoryChosen];
    if (categoryData == null) return;

    for (final lesson in categoryData.lessons) {
      lesson.isCompleted = true;
      lesson.isUnlocked = true;
      for (final a in lesson.assessments) {
        a.isCompleted = true;
        a.isPassed = true;
      }
    }
    categoryData.markFinalTestPassed();
    TrainingNotificationCenter.notifyCategoryCleared(widget.categoryChosen);

    final categoryListItem = categories.firstWhere(
      (c) => c.name == widget.categoryChosen,
      orElse: () => categories.first,
    );
    categoryListItem.isComplete = true;
    categoryListItem.isNext = false;

    final currentIndex = categories.indexWhere(
      (c) => c.name == widget.categoryChosen,
    );
    if (currentIndex != -1 && currentIndex < categories.length - 1) {
      categories[currentIndex + 1].isNext = true;
    }

    MiniTrainingProgress.refreshGlobalProgress();
    _refresh();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("DEBUG: ${widget.categoryChosen} fully cleared")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoryData = trainingData[widget.categoryChosen];
    final lessons = categoryData?.lessons ?? [];
    final completedCount = lessons.where((l) => l.isCompleted).length;
    final finalUnlocked = categoryData?.isFinalTestUnlocked ?? false;
    final categoryCompleted = categoryData?.isCompleted ?? false;

    final progress = lessons.isEmpty ? 0.0 : completedCount / lessons.length;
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
          'Mini Training · ${widget.categoryChosen}',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: Text(
                '$completedCount / ${lessons.length}',
                style: TextStyle(
                  color: AppColors.primaryText(),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ContentBounds(
              maxWidth: 1100,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  _categoryInfoCard(
                    lessonCount: lessons.length,
                    completedCount: completedCount,
                    categoryCompleted: categoryCompleted,
                  ),
                  const Gap(12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.surface(context),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.primaryText(),
                      ),
                    ),
                  ),
                  const Gap(8),
                  Text(
                    'Lessons',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted(context),
                    ),
                  ),
                  const Gap(8),
                  if (TrainixDebug.unlocked) ...[
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: _debugFinishAllLessons,
                          child: const Text('DEBUG: Finish all lessons'),
                        ),
                        OutlinedButton(
                          onPressed:
                              categoryCompleted ? null : _debugClearCategory,
                          child: const Text('DEBUG: Clear whole category'),
                        ),
                      ],
                    ),
                    const Gap(8),
                  ],
                  GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lessons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    crossAxisCount: 4,
                    mainAxisExtent: 192,
                  ),
                  itemBuilder: (context, index) {
                    var data = lessons[index];
                    final isLocked = !data.isUnlocked;
                    final isDone = data.isCompleted;

                    final Color bg;
                    final Color border;
                    final Color accent;
                    if (isDone) {
                      bg = AppColors.completeTint(context);
                      border = AppColors.secondaryText();
                      accent = AppColors.secondaryText();
                    } else if (isLocked) {
                      bg = AppColors.surface(context);
                      border = AppColors.borderIdle(context);
                      accent = AppColors.textMuted(context);
                    } else {
                      bg = AppColors.nextTint(context);
                      border = AppColors.primaryText();
                      accent = AppColors.successText();
                    }

                    return MouseRegion(
                      cursor: isLocked
                          ? SystemMouseCursors.basic
                          : SystemMouseCursors.click,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: isLocked
                              ? null
                              : () async {
                                  Lesson? open = data;
                                  while (open != null && mounted) {
                                    final result =
                                        await Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => CategoryModule(
                                          lesson: open!,
                                          categoryName: widget.categoryChosen,
                                        ),
                                      ),
                                    );
                                    _refresh();
                                    if (result is Lesson) {
                                      open = result;
                                    } else {
                                      open = null;
                                    }
                                  }
                                  if (mounted) _refresh();
                                },
                          child: Container(
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: border.withValues(alpha: 0.85),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: border.withValues(alpha: 0.12),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: accent.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Icon(
                                        isDone
                                            ? Icons.check_rounded
                                            : isLocked
                                                ? Icons.lock_outline_rounded
                                                : Icons.play_lesson_outlined,
                                        size: 16,
                                        color: accent,
                                      ),
                                    ),
                                    const Spacer(),
                                    if (isDone)
                                      Icon(
                                        Icons.check_circle_rounded,
                                        size: 20,
                                        color: accent,
                                      )
                                    else if (isLocked)
                                      Icon(
                                        Icons.lock_rounded,
                                        size: 18,
                                        color: accent,
                                      )
                                    else
                                      Icon(
                                        Icons.play_circle_fill_rounded,
                                        size: 22,
                                        color: accent,
                                      ),
                                  ],
                                ),
                                const Gap(12),
                                Text(
                                  data.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: isLocked
                                        ? AppColors.textMuted(context)
                                        : AppColors.textPrimary(context),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    height: 1.2,
                                  ),
                                ),
                                const Gap(6),
                                Wrap(
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: [
                                    for (final id
                                        in lessonElementIds(data).take(2))
                                      TrainingTagChip(
                                        label: elementShortLabel(id),
                                        maxWidth: 118,
                                      ),
                                  ],
                                ),
                                const Gap(6),
                                if (isLocked)
                                  _statusChip(
                                    'Locked',
                                    AppColors.border(context),
                                    AppColors.textMuted(context),
                                  )
                                else if (isDone)
                                  _statusChip(
                                    data.lastScorePercent != null
                                        ? 'Completed · ${data.lastScorePercent}%'
                                        : 'Completed',
                                    AppColors.completeTint(context),
                                    AppColors.secondaryText(),
                                  )
                                else
                                  _statusChip(
                                    'Ready',
                                    AppColors.nextTint(context),
                                    AppColors.successText(),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                ],
              ),
            ),
          ),
          if (finalUnlocked)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: categoryCompleted
                            ? AppColors.completeTint(context)
                            : AppColors.primaryText(),
                        foregroundColor: categoryCompleted
                            ? AppColors.successText()
                            : AppColors.onPrimary(context),
                        disabledBackgroundColor:
                            AppColors.completeTint(context),
                        disabledForegroundColor: AppColors.successText(),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: categoryCompleted
                              ? BorderSide(
                                  color: AppColors.successText()
                                      .withValues(alpha: 0.35),
                                )
                              : BorderSide.none,
                        ),
                      ),
                      onPressed:
                          categoryCompleted ? null : _openFinalAssessment,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (categoryCompleted) ...[
                            Icon(
                              Icons.check_circle_rounded,
                              size: 18,
                              color: AppColors.successText(),
                            ),
                            const Gap(8),
                          ],
                          Flexible(
                            child: Text(
                              categoryCompleted
                                  ? 'Category Final Assessment · Completed'
                                  : 'Take Category Final Assessment',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (categoryCompleted) ...[
            const Gap(10),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryText(),
                        foregroundColor: AppColors.onPrimary(context),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _goToNextCategory,
                      child: Text(
                        _nextCategoryName() != null
                            ? 'Continue to ${_nextCategoryName()}'
                            : 'Back to categories',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
