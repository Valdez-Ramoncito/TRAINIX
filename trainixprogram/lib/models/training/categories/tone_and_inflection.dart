part of '../training_categories.dart';

final TrainingCategoryData toneInflectionCategory = TrainingCategoryData(
  name: "Tone & Inflection",
  lessons: [
      Lesson(
        id: "ti_1",
        title: "What is Tone and Inflection?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define tone and inflection
- Explain why tone affects trust on a call

## What is Tone and Inflection?
Tone is the overall feeling in your voice.
Inflection is how your pitch rises and falls while speaking.

## Why it matters
Customers react strongly to how something sounds, not only to the words. Tone is part of clear, professional expression and helps keep difficult conversations steady.

## Goal
Sound warm, steady, and professional.

## In difficult moments
Avoid stress-driven tone (anger, sarcasm, or sharp impatience). A calm professional tone supports constructive communication when the customer is upset.

## Required elements
- Warm and steady tone
- Pitch that rises and falls with the meaning
- No flat monotone on key lines
- Calm tone when the customer is upset

## Key Takeaway
Good tone supports empathy and trust even when the message is difficult.

### Sample script
> Example: I am happy to help you with this today.

### Second example
> Example: Your order has arrived. It is at the front desk.

### Use case
> Use case: Open with a warm, steady tone, then keep the same control when the message is difficult.

### Weak vs strong
> Weak: Flat monotone on every line.
> Strong: I am happy to help you with this today.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "ti_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Tone is:",
          options: [
                  "Only the words used",
                  "The overall feeling in your voice",
                  "Only typing speed",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Tone is the overall feeling in your voice.",
        ),
              QuizQuestion(
          question: "Inflection refers to:",
          options: [
                  "Pitch rises and falls",
                  "Account balance",
                  "Hold music",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Inflection is how pitch rises and falls.",
        ),
              QuizQuestion(
          question: "Good tone should sound:",
          options: [
                  "Warm, steady, and professional",
                  "Flat and uninterested",
                  "Aggressive",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Warm, steady, and professional.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "ti_2",
        title: "Using Tone Effectively",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Match tone to the situation without becoming unprofessional
- Stay calm with upset customers

## Using Tone Effectively
Match your tone to the situation while staying professional.

## Helpful Guidelines
- Use a calm tone with upset customers
- Sound friendly and clear in normal requests
- Avoid sounding flat or monotone
- Avoid sounding overly casual in serious situations
- Do not match customer anger with a stressed or sharp tone

## Practice Idea
Say the same sentence in different tones and notice how the meaning changes.

## Required elements
- Match the tone to the situation
- Stay calm with upset customers
- Avoid flat or monotone delivery
- Avoid a casual tone in serious moments
- Do not match anger with a sharp tone

## Key Takeaway
Controlled tone helps the customer feel guided rather than judged.

### Sample script
> Example: I am sorry this happened. Here is what we can do next.

### Second example
> Example: I am here with you. We will take this one step at a time.

### Use case
> Use case: Keep a steady warm tone on the apology, then a clear confident tone on the next step.

### Weak vs strong
> Weak: Sharp or defensive replies when the customer is upset.
> Strong: I am sorry this happened. Here is what we can do next.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "ti_2_quiz",
            type: AssessmentType.quiz,
            title: "Tone Use Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "With upset customers, use a tone that is:",
          options: [
                  "Calm",
                  "Mocking",
                  "Rushed and sharp",
                ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "Stay calm with upset customers.",
        ),
              QuizQuestion(
          question: "Avoid sounding:",
          options: [
                  "Professional",
                  "Flat or monotone",
                  "Clear",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Avoid flat or monotone delivery.",
        ),
        QuizQuestion(
          question: "A caller starts shouting about the wait time. Which reply keeps the stress from rising?",
          options: [
            "Shout back so they hear you",
            "I hear you. I am checking your case now, and I will stay with you until we have a next step.",
            "Say nothing until they stop",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "A calm, steady reply lowers the tension instead of matching it.",
        ),
        QuizQuestion(
          question: "You feel tense after a hard call. What keeps your tone steady before the next caller?",
          options: [
            "One slow breath, drop your shoulders, and start with a calm greeting",
            "Talk faster to clear the queue",
            "Skip the greeting to save time",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "A short reset keeps stress out of your voice on the next call.",
        ),
            ],
          ),
          Assessment(
            id: "ti_2_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice with a warm professional tone.",
            voiceTargetScript: "I am happy to help you with this today.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "ti_final_quiz",
      type: AssessmentType.quiz,
      title: "Tone and Inflection Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "You must say no to a request. Best tone?",
          options: [
            "Flat and cold",
            "Warm and firm, with an option that fits policy",
            "Sharp and impatient",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "A warm firm tone keeps the limit clear without sounding harsh.",
        ),
        QuizQuestion(
          question: "The customer thanks you for the help. Best tone?",
          options: [
            "Warm and sincere",
            "Flat and rushed",
            "Loud and playful",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "A sincere warm tone ends the call well and stays professional.",
        ),
        QuizQuestion(
          question: "Customer is upset about a repeated billing error. Best tone?",
          options: [
            "Calm and steady",
            "Sharp and defensive",
            "Playful and casual",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "Acknowledge the customer's feelings first, then help. Correct choice: Calm and steady",
        ),
        QuizQuestion(
          question: "Your words are correct but tone is flat. Risk?",
          options: [
            "Customer may feel you do not care",
            "No risk",
            "Always better than warmth",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Warm, steady, professional tone supports trust. Correct choice: Customer may feel you do not care",
        ),
        QuizQuestion(
          question: "Normal simple request. Best tone?",
          options: [
            "Friendly and clear",
            "Harsh",
            "Monotone and distant",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Warm, steady, professional tone supports trust. Correct choice: Friendly and clear",
        ),
        QuizQuestion(
          question: "Tone matters because customers respond to:",
          options: [
            "How it sounds as well as the words",
            "Only the exact words",
            "Only chat spelling",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Warm, steady, professional tone supports trust. Correct choice: How it sounds as well as the words",
        ),
        QuizQuestion(
          question: "Serious complaint. Avoid sounding:",
          options: [
            "Overly casual",
            "Professional",
            "Clear",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "The correct answer is: Overly casual",
        ),
        QuizQuestion(
          question: "A caller keeps interrupting you. Which response avoids signs of stress?",
          options: [
            "Speak faster and raise your voice",
            "Pause, lower your volume, and say: I want to get this right. May I finish the last step?",
            "Sigh and go silent",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "A pause and a calm, short request keep the conversation constructive.",
        ),
        QuizQuestion(
          question: "The customer insults you personally. Which response avoids signs of stress?",
          options: [
            "Insult them back",
            "Stay on the issue and say: I want to help. Let us focus on the account.",
            "Go silent for a minute",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "Stay on the task and keep your voice steady.",
        ),
        QuizQuestion(
          question: "You notice your voice rising. What should you do?",
          options: [
            "Speak louder to take control",
            "Pause, breathe, and lower your volume",
            "Rush to end the call",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC2'],
          explanation: "A short pause and lower volume stop the stress from showing.",
        ),
      ],
    ),
    Assessment(
      id: "ti_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase with professional tone.",
      voiceTargetScript: "I am happy to help you with this today.",
    ),
  ],
);
