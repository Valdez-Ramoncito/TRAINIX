part of '../training_categories.dart';

final TrainingCategoryData communicationClarityCategory = TrainingCategoryData(
  name: "Communication Clarity",
  lessons: [
      Lesson(
        id: "cc_1",
        title: "What is Communication Clarity?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define communication clarity using the 3 C's
- Explain why unclear messages slow resolution
- Prefer simple direct language that is clear, concise, and coherent

## What is Communication Clarity?
Communication clarity means expressing ideas in a way that is easy to understand.

## The 3 C's of clear communication
Professional messages should be:
- Clear: the customer understands the meaning the first time
- Concise: short enough to stay focused, without extra noise
- Coherent: ideas follow a sensible order the customer can act on

These three qualities support clear expression when you deliver messages, feedback, and instruction.

## Why it matters
Unclear messages cause confusion, longer chats, and repeated questions.

## Core Idea
Say exactly what you mean using simple and direct language.

## Required elements
- Short readable sentences
- Avoid ambiguous or slang-heavy wording
- One main idea per message when teaching chat clarity
- Structure the customer can act on
- Clear, concise, and coherent wording

## Key Takeaway
Clear, concise, and coherent writing and speaking reduce effort for both the agent and the customer.

### Example
> Example: Your refund has been processed. You should see it in 3 to 5 business days.

### Second example
> Example: The office is on the third floor, room 302, at 14 Market Street.

### Use case
> Use case: You need to share a result and a timeline. Use two short sentences instead of one long vague message.

### Weak vs strong
> Weak: We will get back to you soon regarding the matter.
> Strong: Your refund has been processed. You should see it in 3 to 5 business days.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "cc_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "A chat reply says: ur acct is on hold due to non-pymt. Which rewrite shows clarity?",
          options: [
                  "Your account is on hold. The last payment did not go through.",
                  "Acct issue. Wait.",
                  "Payment problem maybe.",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Express ideas so they are easy to understand.",
        ),
              QuizQuestion(
          question: "Unclear messages often cause:",
          options: [
                  "Faster resolution",
                  "Confusion and repeated questions",
                  "Fewer contacts",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Confusion leads to longer chats and repeated questions.",
        ),
              QuizQuestion(
          question: "You must explain a three-step fix. Which style fits clear communication?",
          options: [
                  "Simple and direct language",
                  "Long unnecessary detail",
                  "Vague timelines",
                ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Simple, direct language reduces effort for both sides.",
        ),
              QuizQuestion(
          question: "The 3 C's of clear communication are:",
          options: [
                  "Cost, count, and close",
                  "Clarity, conciseness, and coherence",
                  "Call, chat, and copy",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clarity, conciseness, and coherence make messages easy to follow.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "cc_2",
        title: "Writing Clearly in Chat",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Write short clear chat steps
- Confirm important details in writing

## Writing Clearly in Chat
Chat requires extra care because the customer cannot hear your tone.

## Helpful Habits
- Use short sentences
- One main idea per message when possible
- Avoid slang and heavy jargon
- Confirm important details in writing

## Required elements
- Short sentences with one idea each
- Common words instead of jargon
- A clear next step in the message
- Check the wording before you send

## Key Takeaway
Clear chat messages prevent misunderstandings and speed up resolution.

### Example
> Example: Step one, open Settings. Step two, choose Network. Step three, turn Airplane Mode on, then off.

### Second example
> Example: I can fix this. First, open Settings. Then tap Privacy. I will wait.

### Use case
> Use case: Give short numbered steps instead of one long technical paragraph.

### Weak vs strong
> Weak: Just go into the network related settings area and toggle the temporary offline mode thing.
> Strong: Step one, open Settings. Step two, choose Network. Step three, turn Airplane Mode on, then off.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "cc_2_quiz",
            type: AssessmentType.quiz,
            title: "Chat Clarity Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "In chat you should prefer:",
          options: [
                  "Long mixed ideas",
                  "Short clear sentences",
                  "Slang",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Short clear sentences work better in chat.",
        ),
              QuizQuestion(
          question: "Important details should be:",
          options: [
                  "Assumed",
                  "Confirmed in writing",
                  "Hidden",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Confirm important details in writing so nothing is missed.",
        ),
            ],
          ),
          Assessment(
            id: "cc_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the message exactly.",
            typingTargetText: "Your refund has been processed. You should see it in 3 to 5 business days.",
          ),
        ],
      ),
      Lesson(
        id: "cc_3",
        title: "Avoiding Ambiguous Language",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Spot vague words that create confusion
- Replace vague timelines with concrete checkpoints

## Avoiding Ambiguous Language
Vague words leave room for confusion.

## Words to Be Careful With
- Soon
- Later
- Maybe
- As soon as possible without a time frame

## Better Approach
Give concrete information whenever you can.
If a time frame is unknown, explain the next checkpoint.

## Required elements
- Replace vague words with exact ones
- Avoid slang and internal shorthand
- Say the exact amount, date, or step
- Confirm the customer understood the message

## Key Takeaway
Specific language builds more trust than vague reassurance.

### Example
> Example: I will check the status and update you within one business day.

### Second example
> Example: The card will arrive within two working days, not today.

### Use case
> Use case: You cannot give an exact completion time. State the next checkpoint instead of saying soon.

### Weak vs strong
> Weak: We will fix this as soon as possible.
> Strong: I will check the status and update you within one business day.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "cc_3_quiz",
            type: AssessmentType.quiz,
            title: "Ambiguity Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Which is more ambiguous?",
          options: [
                  "3 to 5 business days",
                  "Soon",
                  "Tomorrow at 2 PM",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Soon is vague; a specific time frame is clearer.",
        ),
              QuizQuestion(
          question: "If timing is unknown you should:",
          options: [
                  "Say soon only",
                  "Explain the next checkpoint",
                  "Avoid answering",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Explain the next checkpoint you can confirm.",
        ),
            ],
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "cc_final_quiz",
      type: AssessmentType.quiz,
      title: "Communication Clarity Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "You must explain a fee change in one short message. Best wording?",
          options: [
            "Due to several adjustments across the billing system, the amount you see may differ from what you expected.",
            "The monthly fee goes up by 50 pesos on March 1. Your total is now 899 pesos.",
            "There are changes and you will see them.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "The clear version gives the amount and the date in plain words.",
        ),
        QuizQuestion(
          question: "A customer says: I do not understand. What do you do first?",
          options: [
            "Repeat the same sentence louder",
            "Repeat the key point in shorter words and check understanding",
            "End the explanation",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Shorter words and a check keep the message clear.",
        ),
        QuizQuestion(
          question: "Which explanation is coherent?",
          options: [
            "First we verify the account. Then we update the address. Last we confirm the change.",
            "We update the address after the confirm, before the verify, and the account later.",
            "The change is done at some point after you call.",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "The steps follow a clear order the customer can follow.",
        ),
        QuizQuestion(
          question: "Which set best describes clear communication?",
          options: [
            "Long, vague, and jumbled",
            "Clear, concise, and coherent",
            "Fast, loud, and incomplete",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear, concise, and coherent messages are easiest to understand and act on.",
        ),
        QuizQuestion(
          question: "In chat, which message is clearer?",
          options: [
            "Soon maybe it will work.",
            "Your refund has been processed. You should see it in 3 to 5 business days.",
            "Later.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear communication uses specific, simple language. Correct choice: Your refund has been processed. You should see it in 3 to 5 business days.",
        ),
        QuizQuestion(
          question: "Customer asks when a change will show. Weak reply?",
          options: [
            "It should reflect within 24 hours.",
            "Soon.",
            "By tomorrow at 5 PM local time.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "The correct answer is: Soon.",
        ),
        QuizQuestion(
          question: "Best chat habit?",
          options: [
            "One main idea per message when possible",
            "Mix many ideas in one long block",
            "Use slang",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Clear communication uses specific, simple language. Correct choice: One main idea per message when possible",
        ),
        QuizQuestion(
          question: "Ambiguous language often causes:",
          options: [
            "Clearer expectations",
            "Confusion and follow-up questions",
            "Faster trust",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Clear communication uses specific, simple language. Correct choice: Confusion and follow-up questions",
        ),
        QuizQuestion(
          question: "If exact timing is unknown, better approach is:",
          options: [
            "Say ASAP only",
            "Explain the next checkpoint you can confirm",
            "Avoid answering",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "The correct answer is: Explain the next checkpoint you can confirm",
        ),
        QuizQuestion(
          question: "Which message uses clear vocabulary and correct grammar?",
          options: [
            "ur refund done soon lol",
            "Your refund is complete. The money will show in your account in 3 to 5 business days.",
            "Refund been processed, kindly await same.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "Clear vocabulary and correct grammar keep the message easy to read and act on.",
        ),
      ],
    ),
    Assessment(
      id: "cc_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "Your refund has been processed. You should see it in 3 to 5 business days.",
    ),
  ],
);
