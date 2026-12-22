class PerformanceCriterion {
  final String id;
  final String text;

  const PerformanceCriterion(this.id, this.text);
}

const Map<String, List<PerformanceCriterion>> elementPerformanceCriteria = {
  '365-E1': [
    PerformanceCriterion(
      '365-E1-PC1',
      'Express yourself effectively, with accurate and appropriate vocabulary, grammar, and pronunciation.',
    ),
    PerformanceCriterion(
      '365-E1-PC2',
      'Apply the 3 Cs of communication: clarity, conciseness, and coherence.',
    ),
  ],
  '365-E2': [
    PerformanceCriterion(
      '365-E2-PC1',
      'Respond appropriately to questions and requests.',
    ),
    PerformanceCriterion(
      '365-E2-PC2',
      'Respond with awareness of the audience and the purpose.',
    ),
  ],
  '366-E1': [
    PerformanceCriterion(
      '366-E1-PC1',
      'Answer calls following the enterprise inbound procedure.',
    ),
  ],
  '366-E2': [
    PerformanceCriterion(
      '366-E2-PC1',
      'Identify the customer need in a way that avoids irritation.',
    ),
    PerformanceCriterion(
      '366-E2-PC2',
      'Clarify or confirm the customer concern by paraphrasing.',
    ),
  ],
  '366-E3': [
    PerformanceCriterion(
      '366-E3-PC1',
      'Capture and record information from a call accurately.',
    ),
    PerformanceCriterion(
      '366-E3-PC2',
      'Carry out written and verbal instructions accurately.',
    ),
    PerformanceCriterion(
      '366-E3-PC3',
      'Direct the customer concern to the correct department or support group.',
    ),
  ],
  '367-E1': [
    PerformanceCriterion(
      '367-E1-PC1',
      'Sense the feelings of the customer and respond to acknowledge them.',
    ),
    PerformanceCriterion(
      '367-E1-PC2',
      'Show empathy that fits the purpose of the call.',
    ),
  ],
  '367-E2': [
    PerformanceCriterion(
      '367-E2-PC1',
      'Apply techniques that diffuse an upset customer, following process guidelines.',
    ),
    PerformanceCriterion(
      '367-E2-PC2',
      'Avoid signs of stress during the conversation.',
    ),
  ],
};

String criterionLabel(String criterionId) {
  for (final list in elementPerformanceCriteria.values) {
    for (final c in list) {
      if (c.id == criterionId) return c.text;
    }
  }
  return criterionId;
}

String criterionShortLabel(String criterionId) {
  final parts = criterionId.split('-');
  if (parts.length >= 3) {
    return '${parts[parts.length - 2]}-${parts.last}';
  }
  return criterionId;
}

List<PerformanceCriterion> criteriaForCriterionIds(List<String> criterionIds) {
  final wanted = criterionIds.toSet();
  return [
    for (final list in elementPerformanceCriteria.values)
      for (final c in list)
        if (wanted.contains(c.id)) c,
  ];
}

List<PerformanceCriterion> criteriaForElementIds(List<String> elementIds) {
  final seen = <String>{};
  final result = <PerformanceCriterion>[];
  for (final id in elementIds) {
    for (final c in elementPerformanceCriteria[id] ?? const []) {
      if (seen.add(c.id)) result.add(c);
    }
  }
  return result;
}
