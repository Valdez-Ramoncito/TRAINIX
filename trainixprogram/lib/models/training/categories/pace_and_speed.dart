part of '../training_categories.dart';

final TrainingCategoryData paceSpeedCategory = TrainingCategoryData(
  name: "Pace & Speed",
  lessons: [
      Lesson(
        id: "psp_1",
        title: "Why Pace Matters",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Explain why speaking pace matters on a call
- Identify problems caused by speaking too fast or too slow

## Why Pace Matters
Speaking pace affects how easy it is for the customer to understand you. Pace is part of clear oral expression: if the customer cannot follow you, the message is not clear.

## Ideal Pace
Speak at a calm and steady speed.
Not too fast. Not too slow.

## Effects of Poor Pace
- Too fast can sound rushed and hard to follow
- Too slow can sound uncertain or unnatural

## Link to clear communication
A controlled pace supports clarity and conciseness. Rushing adds confusion. Dragging adds noise. Steady pace keeps the message easy to receive.

## Required elements
- Steady pace that the customer can follow
- Slow down for numbers, IDs, and key steps
- Avoid rushing that drops details
- Avoid a pace so slow that it sounds unsure

## Key Takeaway
A controlled pace improves clarity and professionalism. TRAINIX does not treat a single words-per-minute number as a fixed standard.

### Sample script
> Example: I will explain this at a calm and steady pace so it is easy to follow.

### Second example
> Example: I will read the account number slowly, then the amount at normal speed.

### Use case
> Use case: You are about to give several steps. Slow slightly and check understanding.

### Weak vs strong
> Weak: Rushing every word so you can end the call sooner.
> Strong: I will explain this at a calm and steady pace so it is easy to follow.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "psp_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Ideal speaking pace is:",
          options: [
                  "As fast as possible",
                  "Calm and steady",
                  "Extremely slow always",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Calm and steady pace is easiest to follow.",
        ),
              QuizQuestion(
          question: "Speaking too fast can:",
          options: [
                  "Help understanding",
                  "Sound rushed and hard to follow",
                  "Always build trust",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Fast speech can sound rushed and hard to follow.",
        ),
              QuizQuestion(
          question: "Controlled pace improves:",
          options: [
                  "Clarity and professionalism",
                  "Confusion",
                  "Filler words",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "It improves clarity and professionalism.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "psp_2",
        title: "How to Control Your Pace",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Use short pauses between key points
- Slow down on numbers, IDs, and critical steps

## How to Control Your Pace
You can train yourself to speak at a better speed.

## Practical Tips
- Pause briefly between key points
- Focus on clear pronunciation instead of speed
- Record yourself and listen back
- Slow down when explaining important steps

## Required elements
- Pause briefly between key points
- Slow down on numbers, IDs, and critical steps
- Focus on clear words instead of speed
- Check that the customer followed the steps

## Key Takeaway
Pace control is a skill that improves with deliberate practice.

### Sample script
> Example: Speak a little slower on account numbers and addresses so the customer can follow each digit.

### Second example
> Example: The parcel is late. It is at the local depot. It will move tonight.

### Use case
> Use case: When reading back an ID or amount, slow down; return to a natural pace for normal explanation.

### Weak vs strong
> Weak: Saying a long account number in one breath.
> Strong: Speak a little slower on account numbers and addresses so the customer can follow each digit.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "psp_2_quiz",
            type: AssessmentType.quiz,
            title: "Control Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "A practical tip is:",
          options: [
                  "Never pause",
                  "Pause briefly between key points",
                  "Rush important steps",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Pause briefly between key points.",
        ),
              QuizQuestion(
          question: "When explaining important steps you should:",
          options: [
                  "Speed up",
                  "Slow down",
                  "Skip details",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Slow down on important steps.",
        ),
            ],
          ),
          Assessment(
            id: "psp_2_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice at a calm steady pace.",
            voiceTargetScript: "I will explain this at a calm and steady pace so it is easy to follow.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "psp_final_quiz",
      type: AssessmentType.quiz,
      title: "Pace and Speed Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "You must read a long reference number aloud. Best pace?",
          options: [
            "Say it fast in one breath",
            "Say it slowly in small groups, then confirm it",
            "Spell it at top speed",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Grouped, slower speech helps the customer write the number correctly.",
        ),
        QuizQuestion(
          question: "An upset customer is speaking fast. Best pace for you?",
          options: [
            "Match their speed",
            "Speak slower and calmer",
            "Speak louder and faster",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "A slower calm pace helps steady the conversation.",
        ),
        QuizQuestion(
          question: "You have three steps to explain. Best pace?",
          options: [
            "Say all three quickly, then stop",
            "Give one step, pause, then the next",
            "Read the steps from the screen without pauses",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "One step at a time with short pauses is easier to follow.",
        ),
        QuizQuestion(
          question: "The customer says: I am hard of hearing. Best action?",
          options: [
            "Shout the same words",
            "Slow down, speak clearly, and check that they heard you",
            "Rush to finish the call",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "A slower clear pace helps more than a louder voice.",
        ),
        QuizQuestion(
          question: "Which line shows a steady pace?",
          options: [
            "First. We check. The account. Then. We update. The address.",
            "First we check the account, then we update the address, and then we confirm the change with you.",
            "Check account update address confirm change immediately now.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Natural pauses between complete steps sound steady and clear.",
        ),
        QuizQuestion(
          question: "Customer asks you to slow down while you explain a refund process. You should:",
          options: [
            "Continue at the same speed",
            "Slow to a calm steady pace and check understanding",
            "Speak even faster",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Use a calm, steady pace so details are easy to follow. Correct choice: Slow to a calm steady pace and check understanding",
        ),
        QuizQuestion(
          question: "You notice you rush when nervous. Best practice?",
          options: [
            "Pause briefly between key points",
            "Add more filler words",
            "Skip important steps",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "The correct answer is: Pause briefly between key points",
        ),
        QuizQuestion(
          question: "Too-fast speech often causes:",
          options: [
            "Easier understanding",
            "Customers missing details",
            "Better trust always",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Use a calm, steady pace so details are easy to follow. Correct choice: Customers missing details",
        ),
        QuizQuestion(
          question: "Ideal pace is:",
          options: [
            "Calm and steady",
            "Always maximum speed",
            "Extremely slow in every sentence",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Use a calm, steady pace so details are easy to follow. Correct choice: Calm and steady",
        ),
        QuizQuestion(
          question: "When giving critical steps, you should:",
          options: [
            "Speed through them",
            "Slow down and speak clearly",
            "Mumble to finish faster",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Explain solutions clearly and confirm the outcome. Correct choice: Slow down and speak clearly",
        ),
      ],
    ),
    Assessment(
      id: "psp_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "I will explain this at a calm and steady pace so it is easy to follow.",
    ),
  ],
);
