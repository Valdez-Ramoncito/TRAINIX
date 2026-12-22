import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';
import 'package:gap/gap.dart';
import 'package:trainixprogram/models/training/scenarios/scenario_models.dart';

class ScenarioBriefingView extends StatelessWidget {
  final ScenarioDefinition scenario;
  final VoidCallback onStart;

  const ScenarioBriefingView({
    super.key,
    required this.scenario,
    required this.onStart,
  });

  List<String> get _objectives {
    final skills = scenario.targetSkills;
    if (skills.isEmpty) {
      return const [
        'Handle the customer interaction from open to close',
        'Apply the skills listed for this scenario',
      ];
    }
    return [
      for (final s in skills) 'Apply $s appropriately during the interaction',
    ];
  }

  String get _goal {
    final channel = scenario.channel.toLowerCase() == 'voice' ? 'voice' : 'non-voice';
    return 'Complete this $channel scenario with controlled mistakes while covering each mission step.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold(context),
      appBar: AppBar(
        title: const Text('Scenario Briefing'),
        backgroundColor: AppColors.scaffold(context),
        foregroundColor: AppColors.textPrimary(context),
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 980;
          final header = Column(
            children: [
              Text(
                scenario.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                  color: AppColors.textPrimary(context),
                ),
              ),
              const Gap(8),
              Text(
                scenario.isGuided
                    ? 'Guided practice · follow the prompts'
                    : 'Independent practice · soft matching allowed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textMuted(context),
                  fontSize: 13,
                ),
              ),
            ],
          );

          final rail = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _tintCard(
                context,
                badge: 'Objectives',
                icon: Icons.flag_outlined,
                accent: AppColors.primaryText(),
                bg: AppColors.primaryWash(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final o in _objectives)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('• ',
                                style: TextStyle(
                                    color: AppColors.primaryText(),
                                    fontWeight: FontWeight.w700)),
                            Expanded(
                              child: Text(
                                o,
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 1.4,
                                  color: AppColors.textSecondary(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const Gap(6),
                    Text(
                      'Module goal: $_goal',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(12),
              _card(
                context,
                title: 'Target skills',
                icon: Icons.school_outlined,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: scenario.targetSkills
                      .map(
                        (s) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.nextTint(context),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border(context)),
                          ),
                          child: Text(
                            s,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.primaryText(),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              if (scenario.missionSteps.isNotEmpty) ...[
                const Gap(12),
                _card(
                  context,
                  title: 'Mission steps',
                  icon: Icons.checklist_rtl_rounded,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < scenario.missionSteps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                              Expanded(
                                child: Text(
                                  scenario.missionSteps[i].label,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.35,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const Gap(12),
              _sourcesCard(context),
            ],
          );

          final main = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _card(
                context,
                title: 'Customer brief',
                icon: Icons.person_outline,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoLine(context, 'Channel',
                        scenario.channel.toLowerCase() == 'voice' ? 'Voice' : 'Non-Voice'),
                    _infoLine(context, 'Sector', scenario.sector),
                    _infoLine(context, 'Customer', scenario.customerName),
                    _infoLine(context, 'Problem', scenario.problem),
                    _infoLine(context, 'Emotion', scenario.emotion),
                    if (scenario.usesAccountLookup)
                      _infoLine(context, 'Tools', 'Account Lookup required'),
                    _infoLine(
                      context,
                      'Mistake limit',
                      '${scenario.maxMistakes} before restart guidance applies',
                    ),
                  ],
                ),
              ),
              const Gap(12),
              _card(
                context,
                title: 'How this scenario works',
                icon: Icons.route_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _step(context, '1', 'Read the coach guidance when it appears.'),
                    _step(
                      context,
                      '2',
                      'Type, speak, or choose the response when asked.',
                    ),
                    _step(
                      context,
                      '3',
                      'Use Account Lookup only when the scenario requires it.',
                    ),
                    _step(
                      context,
                      '4',
                      scenario.isGuided
                          ? 'Guided mode shows target lines. Soft matching is allowed.'
                          : 'Independent mode scores meaning, not exact wording.',
                    ),
                    _step(
                      context,
                      '5',
                      'Skills match Mini Training lessons. Apply what you already practiced.',
                    ),
                  ],
                ),
              ),
            ],
          );

          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(maxWidth: wide ? 1100 : 640),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            header,
                            const Gap(20),
                            if (wide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(width: 360, child: rail),
                                  const Gap(20),
                                  Expanded(child: main),
                                ],
                              )
                            else ...[
                              rail,
                              const Gap(12),
                              main,
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryText(),
                        foregroundColor: AppColors.onPrimary(context),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: onStart,
                      child: const Text(
                        'Start Scenario',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _sourcesCard(BuildContext context) {
    final body = TextStyle(
      fontSize: 12,
      height: 1.4,
      color: AppColors.textSecondary(context),
    );
    final muted = TextStyle(
      fontSize: 11,
      height: 1.35,
      color: AppColors.textMuted(context),
    );
    final link = TextStyle(
      fontSize: 11,
      height: 1.35,
      color: AppColors.primaryText(),
    );
    return _card(
      context,
      title: 'Sources and how this scenario was formed',
      icon: Icons.menu_book_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('1. Competency standard', style: muted),
          Text(
            'Call Center training aligned to the TESDA TR Contact Center Services NC II (practice for communication and service delivery outcomes).',
            style: body,
          ),
          const Gap(4),
          SelectableText(
            'https://www.tesda.gov.ph/Downloadables/TR%20Contact%20Center%20Services%20NC%20II.pdf',
            style: link,
          ),
          const Gap(8),
          Text('2. How the scenario was written', style: muted),
          Text(
            'Original TRAINIX case design: customer problem, emotion, mission steps, and agent lines (Trainix Support). Built to practice Mini Training skills under a realistic interaction. Not copied from third-party courses.',
            style: body,
          ),
          const Gap(8),
          Text('3. Industry pattern references', style: muted),
          Text(
            'Used to confirm that new agents need repeated scenario practice. Pattern only, not copied scripts.',
            style: muted,
          ),
          const Gap(4),
          Text('TapTalent call center training structure (pattern)', style: body),
          SelectableText(
            'https://taptalent.ai/glossary/call-center-training/',
            style: link,
          ),
          const Gap(4),
          Text('JustCall agent training practice emphasis (pattern)', style: body),
          SelectableText(
            'https://justcall.io/blog/11-best-practices-call-center-agent-training-guide.html',
            style: link,
          ),
        ],
      ),
    );
  }

  Widget _step(BuildContext context, String n, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.nextTint(context),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              n,
              style: TextStyle(
                color: AppColors.primaryText(),
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const Gap(10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.textSecondary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tintCard(
    BuildContext context, {
    required String badge,
    required IconData icon,
    required Color accent,
    required Color bg,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: accent),
              const Gap(8),
              Text(
                badge,
                style: TextStyle(
                  fontSize: 13,
                  color: accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Gap(12),
          child,
        ],
      ),
    );
  }

  Widget _card(
    BuildContext context, {
    required String title,
    required Widget child,
    IconData? icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: AppColors.primaryText()),
                const Gap(8),
              ],
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Gap(12),
          child,
        ],
      ),
    );
  }

  Widget _infoLine(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, height: 1.4),
          children: [
            TextSpan(
              text: '$label: ',
              style: TextStyle(
                color: AppColors.textMuted(context),
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(color: AppColors.textPrimary(context)),
            ),
          ],
        ),
      ),
    );
  }
}
