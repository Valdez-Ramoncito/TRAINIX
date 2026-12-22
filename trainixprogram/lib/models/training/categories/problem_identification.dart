part of '../training_categories.dart';

final TrainingCategoryData problemIdentificationCategory = TrainingCategoryData(
  name: "Problem Identification",
  lessons: [
      Lesson(
        id: "pi_1",
        title: "What is Problem Identification?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define problem identification in customer support
- Place it as the step after Opening and before resolving
- Explain why solving the wrong issue causes repeat contacts
- Name common types of customer concerns

## What is Problem Identification?
Problem identification is the process of finding the real issue behind the customer's concern and confirming it before you solve.

## Where it sits in the call flow
1. Opening Spiel
2. Identify and clarify the customer's need (this skill)
3. Resolve or address the need
4. Confirm the customer is satisfied
5. Closing Spiel

After you open the call, your job is to understand the need clearly. Do not jump to a fix until the issue is identified and confirmed.

## Why it matters
If you solve the wrong problem, the customer will contact you again and remain frustrated.

## Common concern types
Customers may contact you about:
- Product or billing questions
- Account information
- Troubleshooting
- Complaints

Recognizing the type of concern helps you ask better questions and avoid a long irrelevant track.

## Goal
Understand the root cause clearly before offering a solution.

## Required elements
- Correct direction on the stated problem
- Confirmation of the issue with the customer when needed (paraphrase)
- Avoid long irrelevant troubleshooting tracks
- Ask only for missing details, not known facts

## Key Takeaway
Accurate problem identification is the foundation of effective support. It is step 2 of the call flow: identify and clarify the need.

### Example
> Example: Based on what you shared, the main issue is the payment did not process. Is that correct?

### Second example
> Example: When you open the app, is the screen white, or does it show an error?

### Use case
> Use case: The customer describes several symptoms. Confirm the main issue in one clear sentence before you start fixing.

### Weak vs strong
> Weak: Let me try a few random resets.
> Strong: Based on what you shared, the main issue is the payment did not process. Is that correct?
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "pi_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Problem identification is about:",
          options: [
                  "Guessing quickly",
                  "Finding the real issue behind the concern",
                  "Closing the call fast",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Find the real issue behind the customer's concern before solving.",
        ),
              QuizQuestion(
          question: "Where does problem identification sit in the call flow?",
          options: [
                  "After Closing",
                  "After Opening, before resolving the need",
                  "Only at the very end of the call",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Identify and clarify the need after the opening and before you resolve.",
        ),
              QuizQuestion(
          question: "Two agents solve only what the customer first said, not the real issue. What is the likely result?",
          options: [
                  "Repeat contacts and frustration",
                  "Faster resolution",
                  "Higher satisfaction",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Solving the wrong problem causes repeat contacts and frustration.",
        ),
              QuizQuestion(
          question: "A customer says the app closes when uploading a photo. Which concern type is this?",
          options: [
                  "Billing question",
                  "Troubleshooting",
                  "Account activation",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "A fault the customer wants fixed is a troubleshooting concern.",
        ),
              QuizQuestion(
          question: "You should offer a solution:",
          options: [
                  "Before understanding the issue",
                  "After understanding and confirming the root cause",
                  "Without asking questions",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Offer a solution only after the root issue is clear and confirmed.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "pi_2",
        title: "How to Identify the Real Issue",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Use clarifying questions to separate symptoms from the root cause
- Paraphrase or confirm the issue in your own words before solving
- Ask only for missing details

## How to Identify the Real Issue
Use questions and confirmation to find the core problem.

## Useful Steps
- Let the customer explain fully
- Ask clarifying questions
- Separate symptoms from the root cause
- Confirm the issue in your own words (paraphrase)

## Paraphrase means
Say the issue back in a short, clear sentence and check that the customer agrees. This confirms you understood the need before you act.

## Example Questions
- When did this start happening?
- What happens when you try that step?
- Is this the first time you experienced this?

## Key Rules
- Do not re-ask facts the customer already gave
- Do not start long troubleshooting before confirmation
- Match your questions to the concern type (billing, account, troubleshooting, complaint)

## Required elements
- Ask one clear question at a time
- Ask only for details the customer has not given
- Paraphrase the issue back to the customer
- Stay on the stated problem instead of a guessed one
- Confirm before you move to a solution

## Key Takeaway
Good questions reveal the real problem faster than assumptions. Paraphrasing protects accuracy.

### Example
> Example: When did this start, and does it happen on one device or all devices?

### Second example
> Example: You mentioned a late fee and a wrong address. Which one should we fix first?

### Use case
> Use case: Gather time, scope, and impact facts so you do not guess at a solution too early.

### Weak vs strong
> Weak: I already know what it is.
> Strong: When did this start, and does it happen on one device or all devices?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "pi_2_quiz",
            type: AssessmentType.quiz,
            title: "Process Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "A useful step is:",
          options: [
                  "Assume the cause immediately",
                  "Ask clarifying questions",
                  "Skip confirmation",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Clarifying questions help separate symptoms from the real cause.",
        ),
              QuizQuestion(
          question: "Symptoms are different from:",
          options: [
                  "The root cause",
                  "Customer names",
                  "Call times",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Symptoms are what the customer notices; the root cause is why it happens.",
        ),
              QuizQuestion(
          question: "What does paraphrasing the issue mean here?",
          options: [
                  "Ignoring the customer and guessing",
                  "Saying the issue back in your own words and checking they agree",
                  "Reading a long script about company policy",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Paraphrase means restating the issue clearly and confirming understanding.",
        ),
            ],
          ),
          Assessment(
            id: "pi_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the confirmation line exactly.",
            typingTargetText: "Based on what you shared, the main issue is the payment did not process. Is that correct?",
          ),
        ],
      ),
      Lesson(
        id: "pi_3",
        title: "Confirming Before Solving",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Confirm the issue before solving
- Use a short paraphrase or confirmation line the customer can agree with
- Avoid solving before the need is clear

## Confirming Before Solving
Always confirm the issue before moving to a solution.

## Why confirmation matters
It shows the customer you listened and prevents solving the wrong thing. Confirming by paraphrasing is a core part of identifying the customer need.

## Simple Confirmation Line
Based on what you shared, the main issue is [brief summary]. Is that correct?

## Required elements
- Paraphrase the issue in one or two sentences
- Ask the customer to confirm the summary is correct
- Correct the summary if the customer says it is wrong
- Start the solution only after confirmation

## Key Takeaway
A short confirmation step protects accuracy and builds confidence. Do not resolve until the need is identified and confirmed.

### Example
> Example: Based on what you shared, the main issue is the payment did not process. Is that correct?

### Second example
> Example: I think the card was blocked by the bank. Is that what you see on your side?

### Use case
> Use case: You think you understand the issue. Say it back in one sentence and wait for yes before troubleshooting.

### Weak vs strong
> Weak: Okay I will fix it now.
> Strong: Based on what you shared, the main issue is the payment did not process. Is that correct?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "pi_3_quiz",
            type: AssessmentType.quiz,
            title: "Confirmation Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "You should confirm the issue:",
          options: [
                  "After solving",
                  "Before solving",
                  "Never",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Confirm before solving so you do not fix the wrong thing.",
        ),
              QuizQuestion(
          question: "Confirmation helps prevent:",
          options: [
                  "Accurate solutions",
                  "Solving the wrong problem",
                  "Listening",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Confirmation prevents solving the wrong problem.",
        ),
              QuizQuestion(
          question: "Best confirmation style?",
          options: [
                  "Based on what you shared, the main issue is X. Is that correct?",
                  "I already know what is wrong.",
                  "Whatever.",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "A short paraphrase plus a check question confirms the need.",
        ),
            ],
          ),
          Assessment(
            id: "pi_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice the confirmation line.",
            voiceTargetScript: "Based on what you shared, the main issue is the payment did not process. Is that correct?",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "pi_final_quiz",
      type: AssessmentType.quiz,
      title: "Problem Identification Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "A customer says: my internet is bad. Best clarifying question?",
          options: [
            "Did you pay your bill?",
            "Does the drop happen on Wi-Fi only, or also on a wired device?",
            "Do you want a new router?",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "A focused question narrows the failure without irritating the customer.",
        ),
        QuizQuestion(
          question: "The customer lists three complaints. Best paraphrase?",
          options: [
            "So many issues. Let me pick one.",
            "So the bill is higher, the app logs you out, and you want both fixed today. Is that right?",
            "I will note all of that and see what happens.",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "A paraphrase confirms each concern before you act.",
        ),
        QuizQuestion(
          question: "You are not sure what the customer needs. Best move?",
          options: [
            "Guess and start a fix",
            "Ask one focused question, then confirm your understanding",
            "Transfer the call at once",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E1-PC1', '366-E2-PC2'],
          explanation: "Ask, then confirm. That keeps the call on the real need.",
        ),
        QuizQuestion(
          question: "Customer says the app is broken. Best next step?",
          options: [
            "Close the ticket as device issue",
            "Ask clarifying questions to find what exactly fails",
            "Offer a random workaround",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Clarify what fails before you choose a fix.",
        ),
        QuizQuestion(
          question: "In the call flow, identifying the need comes:",
          options: [
            "After Closing",
            "After Opening and before resolving",
            "Only during the Opening Spiel",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Identify and clarify the need after the open and before resolve.",
        ),
        QuizQuestion(
          question: "A symptom is different from:",
          options: [
            "The root cause",
            "The customer name",
            "The call date",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Symptoms are what the customer notices; the root cause is why it happens.",
        ),
        QuizQuestion(
          question: "Customer lists three issues. Best approach?",
          options: [
            "Solve only the last one mentioned",
            "Confirm which issue is the main priority first",
            "Ignore all details",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Confirm the main priority before solving.",
        ),
        QuizQuestion(
          question: "The customer says they were charged twice for one order. Which reply paraphrases?",
          options: [
            "Please hold while I read the policy.",
            "So you were charged twice for one order. Is that right?",
            "I will transfer you now.",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "A paraphrase restates the issue in your own words and checks agreement.",
        ),
        QuizQuestion(
          question: "You should confirm the issue:",
          options: [
            "After solving",
            "Before solving",
            "Never",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Confirm before solving so you do not fix the wrong thing.",
        ),
        QuizQuestion(
          question: "Best confirmation style?",
          options: [
            "Based on what you shared, the main issue is X. Is that correct?",
            "I already know what is wrong.",
            "Whatever.",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "A short paraphrase plus a check question is the strong confirmation style.",
        ),
      ],
    ),
    Assessment(
      id: "pi_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "Based on what you shared, the main issue is the payment did not process. Is that correct?",
    ),
    Assessment(
      id: "pi_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "Based on what you shared, the main issue is the payment did not process. Is that correct?",
    ),
  ],
);
