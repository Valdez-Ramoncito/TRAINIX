part of '../training_categories.dart';

final TrainingCategoryData pronunciationClarityCategory = TrainingCategoryData(
  name: "Pronunciation & Clarity",
  lessons: [
      Lesson(
        id: "pc_1",
        title: "Why Pronunciation Matters",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Explain why clear pronunciation reduces repeats
- Identify common clarity problems on calls

## Why Pronunciation Matters
Clear pronunciation helps the customer understand you the first time. Pronunciation is part of communication proficiency, along with vocabulary and grammar, when you express yourself clearly.

## Goal
Make every important word easy to hear and understand, especially names, numbers, and key instructions.

## Common Challenges
- Ending sounds that disappear
- Words that blend together
- Speaking too softly at the end of sentences

## Required elements
- Speak each word clearly
- Say names, numbers, and terms correctly
- Avoid mumbling or trailing off
- Ask the customer to confirm a hard word or number

## Key Takeaway
Clear pronunciation reduces repetition and frustration and supports overall message clarity.

### Sample script
> Example: That is account number 4-5-8-2. I will say it once more: 4-5-8-2.

### Second example
> Example: My name is Priya. P, R, I, Y, A.

### Use case
> Use case: Speak key numbers clearly and offer a repeat when needed.

### Weak vs strong
> Weak: Mumbling numbers so the customer must ask twice.
> Strong: That is account number 4-5-8-2. I will say it once more: 4-5-8-2.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "pc_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Clear pronunciation helps customers:",
          options: [
                  "Mishear details",
                  "Understand you the first time",
                  "Need more repeats",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "They understand you the first time.",
        ),
              QuizQuestion(
          question: "A customer says: I cannot understand you. Which speech habit likely caused it?",
          options: [
                  "Ending sounds that disappear",
                  "Speaking too clearly",
                  "Steady volume",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Ending sounds that disappear reduce clarity.",
        ),
              QuizQuestion(
          question: "Clear speech reduces:",
          options: [
                  "Repetition and frustration",
                  "Understanding",
                  "Professionalism",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "It reduces repeats and frustration.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "pc_2",
        title: "Improving Clarity",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Apply habits that improve spoken clarity
- Emphasize key information such as numbers and names

## Improving Clarity
Small habits improve how clearly you speak.

## Helpful Habits
- Open your mouth slightly more when speaking
- Finish each word completely
- Emphasize key information
- Keep volume steady

## Practice Idea
Read a short script slowly and clearly, then gradually return to a natural pace while keeping the same clarity.

## Required elements
- Slow down on long or unfamiliar words
- Break a long term into parts
- Check that the customer heard the key detail
- Practice hard words out loud before the call

## Key Takeaway
Clarity is more important than sounding fast or fancy.

### Sample script
> Example: That is account number 4-5-8-2. I will say it once more: 4-5-8-2.

### Second example
> Example: The reference is Tango, Echo, Sierra, Tango. I will repeat it once.

### Use case
> Use case: Enunciate key words and numbers. Offer to repeat when the customer sounds unsure.

### Weak vs strong
> Weak: Rushing soft endings so important words disappear.
> Strong: Finish each word, keep volume steady, and repeat key numbers once.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "pc_2_quiz",
            type: AssessmentType.quiz,
            title: "Clarity Habits Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "A helpful habit is:",
          options: [
                  "Trailing off at the end",
                  "Finishing each word completely",
                  "Swallowing key words",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Finish each word completely.",
        ),
              QuizQuestion(
          question: "Clarity is more important than:",
          options: [
                  "Sounding fast or fancy",
                  "Being understood",
                  "Steady volume",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Being understood matters more than sounding fast.",
        ),
            ],
          ),
          Assessment(
            id: "pc_2_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "Please listen carefully while I repeat that information clearly.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "pc_final_quiz",
      type: AssessmentType.quiz,
      title: "Pronunciation and Clarity Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "A word is hard for you to say. Best habit?",
          options: [
            "Say it fast and move on",
            "Slow down and say it clearly, or use a simpler word",
            "Skip the word",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "Clear delivery or a simpler word keeps the message easy to follow.",
        ),
        QuizQuestion(
          question: "The customer misheard your name. Best action?",
          options: [
            "Repeat it in the same way",
            "Say it slowly and spell it",
            "Tell them it does not matter",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Slow speech and spelling remove the confusion.",
        ),
        QuizQuestion(
          question: "You must read an email address aloud. Best method?",
          options: [
            "Say it as one long word",
            "Say each part clearly and confirm it with the customer",
            "Spell only the first letter",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear parts plus a check prevent errors.",
        ),
        QuizQuestion(
          question: "There is noise on your side of the line. Best action?",
          options: [
            "Speak over the noise",
            "Mute or move away from the noise, then continue clearly",
            "End the call",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "Remove the noise first so your words stay clear.",
        ),
        QuizQuestion(
          question: "Which habit protects clarity on every call?",
          options: [
            "Speak with steady volume and finish word endings",
            "Cover your mouth while you speak",
            "Rush through long words",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Steady volume and complete word endings keep speech clear.",
        ),
        QuizQuestion(
          question: "Customer asks you to repeat a reference number. Best action?",
          options: [
            "Say it faster",
            "Repeat it slowly and clearly, one group at a time",
            "Refuse to repeat",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear pronunciation helps customers understand the first time. Correct choice: Repeat it slowly and clearly, one group at a time",
        ),
        QuizQuestion(
          question: "Words are blending together in your speech. Fix?",
          options: [
            "Finish each word completely and steady your pace",
            "Speak softer at the end",
            "Add more fillers",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "The correct answer is: Finish each word completely and steady your pace",
        ),
        QuizQuestion(
          question: "Clear pronunciation mainly reduces:",
          options: [
            "The need for repeats",
            "Professionalism",
            "Understanding",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear communication uses specific, simple language. Correct choice: The need for repeats",
        ),
        QuizQuestion(
          question: "Important account details should be spoken:",
          options: [
            "Softly and quickly",
            "Clearly with steady volume",
            "As one rushed blur",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "The correct answer is: Clearly with steady volume",
        ),
        QuizQuestion(
          question: "You must read back the customer's name and account number. Best delivery?",
          options: [
            "Say both quickly in one breath",
            "Say the name slowly, then the number in small groups, and repeat once if needed",
            "Skip the name and move to the next step",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Names and numbers are the details customers most often mishear. Slow down, group the digits, and repeat once if needed.",
        ),
      ],
    ),
    Assessment(
      id: "pc_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "Please listen carefully while I repeat that information clearly.",
    ),
  ],
);
