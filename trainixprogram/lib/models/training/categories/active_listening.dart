part of '../training_categories.dart';

final TrainingCategoryData activeListeningCategory = TrainingCategoryData(
  name: "Active Listening",
  lessons: [
      Lesson(
        id: "al_1",
        title: "What is Active Listening?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define active listening in customer service
- List core listening behaviors
- Explain why solving too early causes problems
- Respond appropriately to questions and requests after listening
- Match the answer to the audience and the purpose of the request

## What is Active Listening?
Active listening means giving full attention to the customer and making sure you understand their message.

## Why it matters
Many call problems happen because the agent starts solving before fully understanding the issue.
Listening well also supports difficult conversations: the customer feels heard before you give facts or next steps.

## Core Behaviors
- Focus on the customer
- Do not interrupt
- Listen for both facts and feelings
- Confirm what you heard
- Respond to the actual question or request, not a guessed one

## Know your audience and purpose
Listening also means knowing who is asking and why.
- A customer asking for directions needs the address or the step, not a policy speech
- A customer asking for product details needs the facts that fit their use
- A customer making a complaint needs acknowledgment and the next step
Match the length and the detail of the answer to the request in front of you.

## Required elements
- Restate or confirm the issue when needed
- Do not re-ask core facts already provided
- Use customer details already given in later turns
- Avoid interrupting the customer's explanation

## Key Takeaway
Active listening prevents misunderstandings and makes customers feel respected.

### Example
> Example: Just to confirm, the main issue is that the payment did not go through last night. Is that correct?

### Second example
> Example: So the parcel left the depot on Monday and it still shows as in transit. Is that right?

### Use case
> Use case: The customer explains the problem in detail. Confirm the key points before you start troubleshooting.

### Weak vs strong
> Weak: Okay, restart your device.
> Strong: Just to confirm, the payment failed last night and you still see the charge. Is that correct?
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "al_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "A customer explains a billing problem. Which behavior shows active listening?",
          options: [
                  "Waiting to speak only",
                  "Giving full attention and confirming understanding",
                  "Solving before the customer finishes",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Give full attention and confirm that you understood the message.",
        ),
              QuizQuestion(
          question: "The customer finishes a long story. What should you do next?",
          options: [
                  "Interrupting often",
                  "Confirming what you heard",
                  "Ignoring feelings",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Confirming what you heard prevents misunderstandings.",
        ),
              QuizQuestion(
          question: "Active listening helps prevent:",
          options: [
                  "All product issues",
                  "Misunderstandings",
                  "The need for notes",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Listening carefully reduces misunderstandings and repeat contacts.",
        ),
              QuizQuestion(
          question: "After listening, you should respond to:",
          options: [
                  "A problem you assumed before they finished",
                  "The customer's actual question or request",
                  "Only your script, never their words",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Respond to the real question or request you heard.",
        ),
              QuizQuestion(
          question: "A customer asks for the branch address so they can visit today. Which reply shows you understood the audience and the purpose?",
          options: [
                  "Read the full company history first",
                  "Give the branch address and the opening hours for today",
                  "Ask them to call back later",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "Match the answer to who is asking and why. The customer needs the address and today's opening hours.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "al_2",
        title: "Techniques for Active Listening",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Use paraphrasing and confirmation lines
- Summarize before offering a solution
- Use given details instead of re-asking known facts

## Techniques for Active Listening
Use simple techniques to show you are listening.

## Helpful Techniques
- Brief verbal signals such as I see or Go on
- Paraphrasing the main point
- Asking clarifying questions only for missing details
- Summarizing before offering a solution
- Reusing names, dates, and facts the customer already gave

## Paraphrase
Say the issue back in your own words and check that the customer agrees. This is the same confirm-before-solve habit used in problem identification.

## Required elements
- Let the customer finish before you respond
- Restate or paraphrase the key point
- Ask a short clarifying question when a detail is missing
- Confirm the facts before you act on them

## Key Takeaway
Confirming understanding before solving saves time and reduces repeat contacts.

### Example
> Example: Just to confirm, the internet drops every evening around 8 PM. Is that correct?

### Second example
> Example: Take your time. When you are ready, tell me the last four digits of the card.

### Use case
> Use case: After the customer explains the issue, restate the key points in your own words before you move to a fix.

### Weak vs strong
> Weak: Got it. Let me transfer you.
> Strong: Just to make sure I understand, the main issue is that the payment did not go through last night. Is that correct?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "al_2_quiz",
            type: AssessmentType.quiz,
            title: "Techniques Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "Which is an active listening technique?",
          options: [
                  "Guessing the solution early",
                  "Paraphrasing the main point",
                  "Changing the topic",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Paraphrasing the main point shows you understood the customer.",
        ),
              QuizQuestion(
          question: "Before offering a solution you should:",
          options: [
                  "Summarize and confirm understanding",
                  "Transfer immediately",
                  "End the call",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Summarize and confirm understanding first.",
        ),
              QuizQuestion(
          question: "The customer already gave the account ending. You should:",
          options: [
                  "Ask for the full account number again for no reason",
                  "Use the detail they already gave when you continue",
                  "Ignore the detail and change the subject",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Use details already provided instead of re-asking known facts.",
        ),
            ],
          ),
          Assessment(
            id: "al_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the confirmation line exactly.",
            typingTargetText: "Just to make sure I understand, the main issue is that the payment did not go through last night. Is that correct?",
          ),
        ],
      ),
      Lesson(
        id: "al_3",
        title: "Avoiding Common Listening Mistakes",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify habits that break active listening
- Use finish, confirm, then respond as the better habit
- Keep listening steady during difficult or upset moments

## Avoiding Common Listening Mistakes
Certain habits break active listening, especially when the customer is upset.

## Mistakes to Avoid
- Interrupting the customer
- Assuming you already know the problem
- Thinking about your reply instead of listening
- Jumping to a solution too early
- Re-asking facts already provided
- Matching stress with rushed or defensive replies

## Better Habit
Let the customer finish. Then confirm the issue. Then respond with facts or next steps.

## In difficult conversations
Active listening is one of the main methods used to diffuse tension. Rushing, interrupting, or arguing raises stress. Steady listening lowers it.

## Required elements
- Do not interrupt or finish the customer's sentence
- Do not jump to a fix before the issue is clear
- Do not re-ask facts the customer already gave
- Stay on the customer's stated issue, not a guessed one

## Key Takeaway
Patience at the listening stage leads to cleaner and faster resolutions.

### Example
> Example: Thank you for explaining that. Let me repeat the key points to make sure I have them right.

### Second example
> Example: I want to make sure I have this. You called on Tuesday, and no one returned the call. Correct?

### Use case
> Use case: You feel ready to solve early. Let the customer finish, confirm the issue, then respond.

### Weak vs strong
> Weak: Interrupting with a fix mid-sentence.
> Strong: Let the customer finish. Then confirm the issue. Then respond.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "al_3_quiz",
            type: AssessmentType.quiz,
            title: "Mistakes Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Mid-call, an agent finishes the customer's sentence. Which mistake is this?",
          options: [
                  "Letting the customer finish",
                  "Interrupting the customer",
                  "Confirming the issue",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Interrupting breaks active listening and can miss key details.",
        ),
              QuizQuestion(
          question: "A better habit is:",
          options: [
                  "Solve first, listen later",
                  "Let the customer finish, then confirm, then respond",
                  "Assume the problem immediately",
                ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Finish, confirm, then respond is the strong habit.",
        ),
              QuizQuestion(
          question: "In a difficult conversation, active listening helps you:",
          options: [
                  "Talk over the customer until they stop",
                  "Diffuse tension by hearing them fully before facts and next steps",
                  "Skip confirmation",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Listening fully is a core method for managing difficult conversations.",
        ),
        QuizQuestion(
          question: "A caller says the workshop is noisy and they cannot hear well. What should you do?",
          options: [
            "Speak plainly, slow down, and check that the key points were heard",
            "Keep your normal fast pace",
            "Send them to the website and end the call",
          ],
          correctIndex: 0,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "Awareness of the audience means matching your pace and words to the caller's situation.",
        ),
        QuizQuestion(
          question: "A caller asks for directions to the nearest branch. Which reply fits the request and the caller?",
          options: [
            "Read the full company directory",
            "Name two nearby landmarks, then give the street and the opening hours",
            "Tell them to search online",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "The reply matches the purpose, which is to help the caller get to the branch.",
        ),
            ],
          ),
          Assessment(
            id: "al_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this confirmation line.",
            voiceTargetScript: "Just to make sure I understand, the main issue is that the payment did not go through last night. Is that correct?",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "al_final_quiz",
      type: AssessmentType.quiz,
      title: "Active Listening Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "Customer is mid-explanation and you already know a possible fix. You should:",
          options: [
            "Interrupt with the fix",
            "Let them finish, then confirm understanding",
            "Transfer immediately",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Let them finish, then confirm understanding.",
        ),
        QuizQuestion(
          question: "Customer describes a failed payment. Best next line?",
          options: [
            "Just to make sure I understand, the payment did not go through last night. Is that correct?",
            "Anyway, try again later.",
            "That is your bank's problem.",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Paraphrase and confirm before solving.",
        ),
        QuizQuestion(
          question: "Which behavior breaks active listening?",
          options: [
            "Paraphrasing",
            "Assuming the problem before they finish",
            "Asking a clarifying question",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Assuming early breaks listening.",
        ),
        QuizQuestion(
          question: "A customer says: You are not listening. Which habit fixes this fastest?",
          options: [
            "Waiting to speak only",
            "Full attention, comprehension, and appropriate response",
            "Solving as fast as possible",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Listen, comprehend, and respond to the real request.",
        ),
        QuizQuestion(
          question: "Customer already gave the ticket number. Best habit?",
          options: [
            "Ask for it again immediately",
            "Use the ticket number they already provided",
            "Ignore it and open a new ticket without reason",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Use details already given.",
        ),
        QuizQuestion(
          question: "In a difficult call, active listening helps you:",
          options: [
            "Diffuse tension before you give facts and next steps",
            "Win the argument faster",
            "Skip acknowledgment",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Listening is a method for managing difficult conversations.",
        ),
        QuizQuestion(
          question: "The customer asks: Did you hear what I said about the payment? Best response?",
          options: [
            "Please repeat everything from the start.",
            "Yes. You said the payment failed last night and you still see the charge. Is that correct?",
            "Let us move on to something else.",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC1'],
          explanation: "Answer the actual question and show you heard the details the customer already gave.",
        ),
        QuizQuestion(
          question: "A customer asks for the branch address so they can visit today. Which reply shows awareness of the audience and the purpose?",
          options: [
            "We are open. Next.",
            "You can visit today. The branch is at 12 Rizal Street, open until 6 p.m. I can send the map link.",
            "Check the website.",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "It answers the real request with details a person going there can use.",
        ),
        QuizQuestion(
          question: "A caller asks only for the store opening hours. Which reply fits the request and the purpose?",
          options: [
            "We open at 9 a.m. and close at 6 p.m. today.",
            "Please hold while I read the full policy.",
            "Why do you need to know?",
          ],
          correctIndex: 0,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "A short, direct answer fits a simple request with a clear purpose.",
        ),
        QuizQuestion(
          question: "A caller asks how to return an item. Which reply shows awareness of the audience and purpose?",
          options: [
            "Read the policy on the website.",
            "You can return it within 30 days. Bring the item and the receipt to any branch.",
            "Returns are complicated. Call again later.",
          ],
          correctIndex: 1,
          elementIds: ['365-E2'],
          criterionIds: ['365-E2-PC2'],
          explanation: "It gives the caller the facts they need to act.",
        ),
      ],
    ),
    Assessment(
      id: "al_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "Just to make sure I understand, the main issue is that the payment did not go through last night. Is that correct?",
    ),
    Assessment(
      id: "al_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "Just to make sure I understand, the main issue is that the payment did not go through last night. Is that correct?",
    ),
  ],
);
