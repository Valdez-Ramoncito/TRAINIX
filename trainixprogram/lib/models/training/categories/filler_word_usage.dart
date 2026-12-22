part of '../training_categories.dart';

final TrainingCategoryData fillerWordUsageCategory = TrainingCategoryData(
  name: "Filler Word Usage",
  lessons: [
      Lesson(
        id: "fw_1",
        title: "What are Filler Words?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify common filler words
- Explain why excess fillers hurt professionalism

## What are Filler Words?
Filler words are sounds or words used while thinking, such as um, uh, like, or you know.

## Why they matter
Too many fillers make speech sound unsure or unprofessional. They also hurt conciseness: extra noise makes the message longer and harder to follow.

## Common Fillers
- um
- uh
- like
- you know
- basically

## Link to clear expression
Cleaner lines support concise professional communication. A short pause or a prepared line is clearer than a string of fillers.

## Required elements
- Recognize common fillers such as um, ah, like, and you know
- Keep the main message free of fillers
- Pause instead of filling a silence
- Speak slowly enough to avoid fillers

## Key Takeaway
Reducing fillers makes your speech sound more confident, concise, and clear.

### Sample script
> Example: One moment while I check that for you.

### Second example
> Example: Your order should arrive tomorrow before six. Let me confirm the address.

### Use case
> Use case: You need thinking time. Use a short clean line or a silent pause instead of fillers.

### Weak vs strong
> Weak: Um, like, you know, basically the thing is...
> Strong: One moment while I check that for you.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "fw_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Filler words are:",
          options: [
                  "Required policy terms",
                  "Sounds or words used while thinking",
                  "Customer account numbers",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "They are sounds or words used while thinking, like um or uh.",
        ),
              QuizQuestion(
          question: "Too many fillers can make speech sound:",
          options: [
                  "More confident",
                  "Unsure or unprofessional",
                  "Clearer",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "They can make speech sound unsure or unprofessional.",
        ),
              QuizQuestion(
          question: "An example filler is:",
          options: [
                  "um",
                  "account",
                  "refund",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "um is a common filler.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "fw_2",
        title: "How to Reduce Fillers",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Replace fillers with short pauses or prepared lines
- Practice cleaner responses out loud

## How to Reduce Fillers
You can replace fillers with short pauses.

## Practical Approach
- Notice when you use fillers
- Pause silently instead of filling the space
- Prepare key phrases in advance
- Practice short responses out loud

## Required elements
- Pause briefly instead of using a filler
- Slow down when you feel a filler coming
- Plan the first sentence before you speak
- Replace the filler with a short clear phrase
- Record yourself and note where fillers appear

## Key Takeaway
A short clean pause sounds more professional than a string of filler words.

### Sample script
> Example: Prefer a short pause over um or like while you look up the account.

### Second example
> Example: Let me check that. One moment, please.

### Use case
> Use case: If you need a moment, say One moment while I check that instead of filling silence with fillers.

### Weak vs strong
> Weak: Filling every silence with um and like.
> Strong: One moment while I check that for you.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "fw_2_quiz",
            type: AssessmentType.quiz,
            title: "Reduction Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "A better replacement for fillers is:",
          options: [
                  "More fillers",
                  "A short silent pause",
                  "Longer rambling",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A short silent pause sounds cleaner.",
        ),
              QuizQuestion(
          question: "Preparing key phrases helps you:",
          options: [
                  "Use more fillers",
                  "Reduce hesitation fillers",
                  "Avoid all speech",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Prepared phrases reduce hesitation fillers.",
        ),
            ],
          ),
          Assessment(
            id: "fw_2_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Say this without fillers.",
            voiceTargetScript: "Let me check that for you right away.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "fw_final_quiz",
      type: AssessmentType.quiz,
      title: "Filler Word Usage Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "You lose your place in the middle of a sentence. Best move?",
          options: [
            "Say um and start again",
            "Pause for a moment, then continue with the main point",
            "Talk faster to cover the gap",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "A short silent pause sounds more controlled than a filler.",
        ),
        QuizQuestion(
          question: "The caller is silent after your question. Best response?",
          options: [
            "Fill the silence with um and like",
            "Wait a moment, then rephrase the question without fillers",
            "Ask the question again in a louder voice",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "A short wait and a clean rephrase keep your speech clear.",
        ),
        QuizQuestion(
          question: "You need to look up a reference number. Best line?",
          options: [
            "Um, ah, wait, the number is, uh",
            "One moment while I pull that up.",
            "I will check later.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A short prepared line replaces a string of fillers.",
        ),
        QuizQuestion(
          question: "You feel nervous at the start of a call. Best habit?",
          options: [
            "Speak fast and hope for the best",
            "Slow down and say the prepared opening line",
            "Stay quiet until you calm down",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "A slower start and a prepared line reduce hesitation.",
        ),
        QuizQuestion(
          question: "Which habit lowers fillers over time?",
          options: [
            "Memorize long scripts word for word",
            "Prepare key phrases and use short pauses in practice",
            "Avoid all practice calls",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Prepared phrases and pauses give you clean options under pressure.",
        ),
        QuizQuestion(
          question: "You need a second to check a screen. Better choice?",
          options: [
            "um um um",
            "A short silent pause, then respond",
            "you know like basically",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "The correct answer is: A short silent pause, then respond",
        ),
        QuizQuestion(
          question: "Customer hears many fillers in your greeting. Likely effect?",
          options: [
            "You sound more unsure",
            "You sound more confident",
            "No effect",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A professional opening uses a clear greeting structure. Correct choice: You sound more unsure",
        ),
        QuizQuestion(
          question: "Best way to reduce fillers?",
          options: [
            "Prepare key phrases and pause instead of filling silence",
            "Use more fillers",
            "Avoid all pauses forever",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Replace fillers with short pauses to sound more confident. Correct choice: Prepare key phrases and pause instead of filling silence",
        ),
        QuizQuestion(
          question: "Which is a filler?",
          options: [
            "um",
            "account number",
            "refund",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Replace fillers with short pauses to sound more confident. Correct choice: um",
        ),
        QuizQuestion(
          question: "During a live call, replacing fillers with pauses usually sounds:",
          options: [
            "More professional",
            "Less professional",
            "Rude by default",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Replace fillers with short pauses to sound more confident. Correct choice: More professional",
        ),
      ],
    ),
    Assessment(
      id: "fw_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly without fillers.",
      voiceTargetScript: "Let me check that for you right away.",
    ),
  ],
);
