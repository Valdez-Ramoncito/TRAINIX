part of '../training_categories.dart';

final TrainingCategoryData positiveScriptingCategory = TrainingCategoryData(
  name: "Positive Scripting",
  lessons: [
      Lesson(
        id: "ps_1",
        title: "What is Positive Scripting?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define positive scripting in customer service
- Explain why wording changes how information feels
- Recognize constructive communication as the goal under pressure
- Recognize a solution focused alternative to a flat refusal

## What is Positive Scripting?
Positive scripting means choosing words that sound helpful, constructive, and solution focused.

## Why it matters
The same information can feel negative or positive depending on how you say it.
Positive language reduces tension and keeps the conversation moving forward.

## Link to difficult conversations
When a customer is upset or the answer is limited, constructive wording is a core method for managing the moment. Positive scripting is not cheerfulness. It is clear, respectful language that still moves the call forward.

## Required elements
- Avoid flat refusal with no path forward
- State limits with an alternative or next step when possible
- Keep wording constructive under pressure
- Recover after a hard no in the same turn when recovery is possible

## Key Takeaway
Positive scripting is not about being overly cheerful. It is about framing information in a useful and respectful way.

### Example
> Example: Here is what we can do to help you with that.

### Second example
> Example: I can see the problem, and I can fix it now.

### Use case
> Use case: Policy blocks the exact request. State the limit clearly, then offer a workable next step or option.

### Weak vs strong
> Weak: We cannot process that request.
> Strong: Here is what we can do to help you with that.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "ps_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "A customer says: So I get nothing? Which reply uses positive scripting?",
          options: [
                  "You get nothing. That is the rule.",
                  "I cannot do that today. I can book the earliest slot for you.",
                  "That is not my decision.",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Positive scripting means choosing helpful, constructive, solution-focused words.",
        ),
              QuizQuestion(
          question: "A customer is tense about a delay. What does positive scripting do?",
          options: [
                  "It makes calls longer",
                  "It reduces tension and keeps the conversation moving",
                  "It replaces the need for solutions",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "It reduces tension and keeps the conversation moving forward.",
        ),
              QuizQuestion(
          question: "You must say no to a request. Which approach is positive scripting?",
          options: [
                  "Being overly cheerful",
                  "Framing information in a useful, constructive way",
                  "Ignoring difficult topics",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "It is about constructive framing, not empty cheerfulness.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "ps_2",
        title: "Turning Negative Phrases Around",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Rewrite common negative phrases into constructive ones
- Prefer next step language over absolute refusals

## Turning Negative Phrases Around
Many common phrases can be improved with small changes.

## Common Changes
- Cannot becomes Here is what we can do
- No becomes Let me check another option
- You have to becomes You can
- That is not possible becomes A better option is

## Practice Idea
Take a negative sentence and rewrite it so it focuses on what is possible.

## Required elements
- Replace a flat no with what can be done
- State the limit and the option in the same turn
- Keep the wording short and specific
- Avoid blaming or scolding language

## Key Takeaway
Small wording changes can make a big difference in how the customer feels.

### Example
> Example: I can help review that charge with you. Here is what I can do next.

### Second example
> Example: I can raise the refund request today and send you the reference.

### Use case
> Use case: Replace negative phrasing like You have to wait with a clear next step the customer can follow.

### Weak vs strong
> Weak: You have to wait.
> Strong: You can expect an update within one business day, and I will confirm the status with you now.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "ps_2_quiz",
            type: AssessmentType.quiz,
            title: "Phrase Check",
            instructions: "Choose the better wording.",
            quizQuestions: [
              QuizQuestion(
          question: "Which is more positive?",
          options: [
                  "We cannot do that",
                  "Here is what we can do",
                  "That is impossible",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Focus on what you can do, not only on what you cannot do.",
        ),
              QuizQuestion(
          question: "A better version of You have to is:",
          options: [
                  "You must",
                  "You can",
                  "You failed to",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "You can is more collaborative and less demanding.",
        ),
            ],
          ),
          Assessment(
            id: "ps_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the positive phrase exactly.",
            typingTargetText: "Here is what we can do to help you with that.",
          ),
        ],
      ),
      Lesson(
        id: "ps_3",
        title: "Positive Language in Difficult Moments",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Use constructive communication when the answer is limited
- Pair acknowledgment with facts and a clear next action
- Avoid stress-driven wording that shuts the conversation down

## Positive Language in Difficult Moments
When a customer is upset or the answer is not ideal, constructive wording is part of managing the difficult conversation.

## Useful Approaches
- Acknowledge the situation first
- Share accurate limits with plain reasoning
- Focus on the next helpful step
- Offer clear options when possible
- Avoid absolute words like never or impossible when a partial path exists

## What constructive means here
Constructive communication does not hide a real limit. It states the limit, explains briefly why when needed, and still offers a workable next step.

## Required elements
- Use constructive wording when the answer is limited
- Name the limit and the next step together
- Stay respectful under pressure
- Avoid sarcasm, blame, and flat refusal

## Key Takeaway
Positive scripting works best when it is honest and paired with a clear next action under pressure.

### Example
> Example: I understand this has been frustrating. Let me walk you through the fastest way to resolve it.

### Second example
> Example: The app is down. Your booking is safe, and I can send the details by email now.

### Use case
> Use case: The customer is upset and the ideal answer is not available. Acknowledge the impact, state the limit constructively, then guide the best available next step.

### Weak vs strong
> Weak: That is impossible.
> Strong: I cannot complete that exact request, but here is the fastest option we can take right now.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "ps_3_quiz",
            type: AssessmentType.quiz,
            title: "Difficult Moments Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "In a difficult moment you should:",
          options: [
                  "Ignore the customer's feelings",
                  "Acknowledge the situation then focus on the next step",
                  "Promise anything to end the call",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Acknowledge the situation first, then focus on the next helpful step.",
        ),
              QuizQuestion(
          question: "Which word is better to avoid when a partial path exists?",
          options: [
                  "Option",
                  "Impossible",
                  "Help",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Absolute words like impossible can shut down the conversation.",
        ),
              QuizQuestion(
          question: "The customer says: This is a scam. You must state a limit. Which reply is constructive?",
          options: [
                  "Hiding every limit",
                  "Stating limits honestly with a workable next step",
                  "Matching the customer's anger",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Be honest about limits and still offer a workable next step.",
        ),
            ],
          ),
          Assessment(
            id: "ps_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "I understand this has been frustrating. Let me walk you through the fastest way to resolve it.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "ps_final_quiz",
      type: AssessmentType.quiz,
      title: "Positive Scripting Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "Your screen is down and you cannot check the account. Best line?",
          options: [
            "I cannot help you right now.",
            "I cannot open the account screen right now. I can take the details and call you back within the hour.",
            "The system is broken. Try later.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "State the limit honestly and give a workable next step.",
        ),
        QuizQuestion(
          question: "The customer asks for a discount you cannot give. Best line?",
          options: [
            "No discount. That is final.",
            "I cannot change the price, but I can check which plan gives you the best value.",
            "Everyone asks that.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "The refusal stays clear and adds a useful option.",
        ),
        QuizQuestion(
          question: "Which sentence is positive and concise?",
          options: [
            "Unfortunately, due to the current situation, it may not be possible for us to process the request at this time.",
            "I can send the form now. It takes two minutes to complete.",
            "You must wait for the form and there is nothing I can do.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Short, clear wording keeps the message positive and easy to act on.",
        ),
        QuizQuestion(
          question: "A customer asks for a feature you cannot provide. Best response?",
          options: [
            "We cannot do that.",
            "Here is what we can do instead.",
            "That is impossible.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Focus on the workable alternative.",
        ),
        QuizQuestion(
          question: "Which line is more positive?",
          options: [
            "You have to submit the form again.",
            "You can resubmit the form and I will guide you.",
            "You failed to submit it correctly.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "You can plus guidance is constructive.",
        ),
        QuizQuestion(
          question: "A customer is told no refund is available. Best framing?",
          options: [
            "No refund. Ever.",
            "A refund is not available, but here are the options we can offer.",
            "There is nothing to discuss.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "State the limit and offer available options.",
        ),
        QuizQuestion(
          question: "Positive scripting works best when it is:",
          options: [
            "Honest and paired with a next step",
            "Overly cheerful with no action",
            "Filled with absolute words like never",
          ],
          correctIndex: 0,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Honesty plus a next step is the strong pattern.",
        ),
        QuizQuestion(
          question: "In a difficult conversation, constructive wording helps you:",
          options: [
            "Win an argument",
            "Diffuse tension while still stating limits and next steps",
            "Avoid listening",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Constructive language supports difficult-conversation management.",
        ),
        QuizQuestion(
          question: "Weak response under pressure?",
          options: [
            "I cannot complete that exact request, but here is the fastest option we can take.",
            "That is impossible.",
            "Here is what we can do next.",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Impossible with no path is a weak hard stop.",
        ),
        QuizQuestion(
          question: "Which rewrite is clear, short, and still honest about what happens next?",
          options: [
            "Due to current processing timelines, an immediate update is not feasible at this time.",
            "The update will show tomorrow. I will call you at 10 AM to confirm it.",
            "Your request has been forwarded for further review and consideration.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A strong rewrite is clear, short, and still honest about what happens next.",
        ),
      ],
    ),
    Assessment(
      id: "ps_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "Here is what we can do to help you with that.",
    ),
    Assessment(
      id: "ps_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "I understand this has been frustrating. Let me walk you through the fastest way to resolve it.",
    ),
  ],
);
