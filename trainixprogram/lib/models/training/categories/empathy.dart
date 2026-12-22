part of '../training_categories.dart';

final TrainingCategoryData empathyCategory = TrainingCategoryData(
  name: "Empathy",
  lessons: [
      Lesson(
        id: "em_1",
        title: "What is Empathy in Customer Service?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify what empathy means in customer service
- Explain why acknowledgment comes before solving
- Match empathy to the purpose of the call
- Tell the difference between empathy and agreeing with every complaint

## What is Empathy in Customer Service?
Empathy means recognizing the customer's feelings and showing that you understand them.

## Why it is important
Customers want to feel heard before they want a solution.
Showing empathy builds trust and lowers tension.

## Match empathy to the purpose of the call
The same skill applies whether the customer is:
- Asking for information or directions
- Requesting product information
- Making a complaint or following up on a complaint
- Requesting account activation or deactivation

Acknowledge the impact that fits that purpose. A billing complaint needs acknowledgment of the worry or frustration. A simple information request may need a lighter, still respectful acknowledgment.

## Simple Definition
Empathy is not agreeing with everything the customer says.
It is acknowledging how the situation affects them.

## Required elements
- Explicit acknowledgment of impact or emotion
- Specificity to what the customer said when possible
- Transition to a clear next step
- No empty promises

## Key Takeaway
Empathy creates a human connection that makes the rest of the call easier.

### Example
> Example: I understand how this is affecting you. Let me help with that right now, step by step.

### Second example
> Example: I am sorry. Losing those photos must be very upsetting. Let me check the backup now.

### Use case
> Use case: A customer is worried or confused. Acknowledge the feeling first, then give one clear next step so they feel heard.

### Weak vs strong
> Weak: Calm down.
> Strong: I understand how frustrating this delay has been. Let me review this with you now.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "em_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "A customer says their father died and they need the line cancelled. Which reply shows empathy?",
          options: [
                  "Agreeing with every complaint",
                  "Recognizing and acknowledging the customer's feelings",
                  "Avoiding emotional topics",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Empathy is recognizing and acknowledging the customer's feelings.",
        ),
              QuizQuestion(
          question: "A customer is angry about a repeat charge. What does empathy do first?",
          options: [
                  "It replaces solutions",
                  "It builds trust and lowers tension",
                  "It shortens every call automatically",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "It builds trust and lowers tension before you solve the issue.",
        ),
              QuizQuestion(
          question: "Empathy should match:",
          options: [
                  "A fixed joke for every call",
                  "The purpose of the call and the impact on the customer",
                  "Only angry customers",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC2'],
          explanation: "Match acknowledgment to the purpose of the call and the customer's impact.",
        ),
              QuizQuestion(
          question: "A customer says: Nobody listens. Which reply shows empathy?",
          options: [
                  "Winning arguments",
                  "Showing you understand the impact on the customer",
                  "Reading a long script",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Show you understand the impact on the customer without needing to agree with everything.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "em_2",
        title: "How to Show Empathy",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Choose a useful empathy phrase for a frustrated customer
- Move from acknowledgment to help without skipping the feeling

## How to Show Empathy
Empathy is shown through words and tone.

## Useful Phrases
- I understand how frustrating that must be
- I can see why this is important to you
- Thank you for explaining the situation
- I am sorry you had to deal with this

## Match the purpose of the call
The purpose of the call sets the weight of the empathy.
- Asking for information or directions needs a light, respectful tone
- Requesting product information needs attention to what matters to the customer
- Making a complaint or following up on one needs a fuller acknowledgment
- Requesting activation or deactivation needs recognition of the change it causes

## Tips
- Match the seriousness of the situation
- Be specific when possible
- Do not sound scripted
- Move to help after acknowledging the feeling

## Required elements
- Name the customer's feeling or the impact
- Use details from what the customer said
- Keep the acknowledgment short and sincere
- Move from acknowledgment to a clear next step

## Key Takeaway
A short genuine acknowledgment is more effective than a long generic statement.

### Example
> Example: I understand how frustrating this delay must be. Thank you for telling me what happened.

### Second example
> Example: I understand the wait has been long, and I am sorry. I can see the refund left us today.

### Use case
> Use case: A customer is upset about a missed appointment. Acknowledge the feeling before you dig into details or solutions.

### Weak vs strong
> Weak: I understand.
> Strong: I understand how frustrating this delay must be. Thank you for telling me what happened.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "em_2_quiz",
            type: AssessmentType.quiz,
            title: "Empathy Phrases Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "Which is a useful empathy phrase?",
          options: [
                  "That is not my problem",
                  "I understand how frustrating that must be",
                  "You should have known better",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "A clear acknowledgment of frustration shows the customer they are heard.",
        ),
              QuizQuestion(
          question: "After acknowledging the feeling you should:",
          options: [
                  "End the call",
                  "Move toward helping",
                  "Argue the policy first",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Move toward helping once the feeling is acknowledged.",
        ),
              QuizQuestion(
          question: "A customer calls to deactivate a line after a family member passed away. Which acknowledgment fits the purpose of the call?",
          options: [
                  "Great, I can close that today. Anything else?",
                  "I am sorry for your loss. I can help you close the line, and we can take it at your pace.",
                  "Please hold while I check the policy.",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC2'],
          explanation: "The purpose is a sensitive closure, so the acknowledgment must match its weight.",
        ),
            ],
          ),
          Assessment(
            id: "em_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the empathy phrase exactly.",
            typingTargetText: "I understand how frustrating that must be.",
          ),
        ],
      ),
      Lesson(
        id: "em_3",
        title: "Empathy Without Overpromising",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Pair empathy with honest next steps
- Avoid promising outcomes you cannot deliver

## Empathy Without Overpromising
Showing care does not mean promising things you cannot deliver.

## Good Balance
- Acknowledge the feeling
- Stay honest about what you can do
- Offer a clear next step

## Required elements
- Acknowledge the feeling first
- State only what you can do in process
- Give one clear next step
- Do not promise an outcome you cannot control

## Key Takeaway
Empathy plus honesty builds more trust than empty reassurance.

### Example
> Example: I understand this delay has been inconvenient. Here is what I can do right now to move this forward.

### Second example
> Example: I cannot promise the full amount today. I can start the review now and call you by Friday.

### Use case
> Use case: The customer wants a guarantee you cannot give. Acknowledge the impact, state what you can do, and give one clear next step.

### Weak vs strong
> Weak: I promise this will never happen again.
> Strong: I understand this delay has been inconvenient. Here is what I can do right now to move this forward.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "em_3_quiz",
            type: AssessmentType.quiz,
            title: "Balance Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "The customer asks for a refund today. You cannot promise bank timing. Which reply fits?",
          options: [
                  "Promise anything",
                  "Acknowledge feelings and stay honest about next steps",
                  "Avoid empathy entirely",
                ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Be caring and honest about what you can actually do next.",
        ),
              QuizQuestion(
          question: "Empty reassurance is weaker than:",
          options: [
                  "Honesty with a clear next step",
                  "Ignoring the issue",
                  "Blaming another team",
                ],
          correctIndex: 0,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Honesty paired with a clear next step builds more trust.",
        ),
            ],
          ),
          Assessment(
            id: "em_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "I understand this delay has been inconvenient. Here is what I can do right now to move this forward.",
          ),
        ],
      ),
      Lesson(
        id: "em_4",
        title: "Managing Difficult Conversations",
        order: 4,
        content: """## Learning objectives
After this lesson, you will be able to:
- Apply methods that help diffuse an upset customer
- Use facts, clear reasoning, and constructive wording under pressure
- Avoid stress manifestations that make the conversation worse

## Managing Difficult Conversations
Some calls involve anger, repeated complaints, or high frustration. Empathy still starts with acknowledgment. You also need methods that calm the conversation without arguing.

## Methods that help diffuse tension
- Active listening: let the customer finish and confirm what you heard
- Providing facts: share accurate process information without debating the person
- Sharing your reasoning: explain why a step is needed in plain language
- Communicating constructively: focus on what can be done next

## What to avoid
- Matching the customer's anger
- Sarcasm or blame
- Empty promises to stop the emotion
- Talking over the customer

## Link to other skills
Difficult conversations use empathy, active listening, and positive scripting together. Acknowledge first, listen fully, then use constructive next-step language.

## Required elements
- Let the customer finish before you answer
- Share facts and your reasoning in plain language
- Focus the wording on what can be done next
- Avoid matching anger, sarcasm, or blame
- Keep a steady tone through the call

## Key Takeaway
Diffusing an upset customer means steady acknowledgment, facts, and a constructive path forward, not a debate.

### Example
> Example: I hear how urgent this is for you. Here is what I can do in process right now, and I will stay with you through the next step.

### Second example
> Example: I hear you both. Let me help each of you in turn, starting with the line that is down.

### Use case
> Use case: A customer is upset about a repeated billing error. Acknowledge the impact, confirm the facts, explain the next process step, and avoid arguing about who is at fault.

### Weak vs strong
> Weak: You need to calm down or I cannot help you.
> Strong: I understand this has been stressful. Let me confirm the charges with you, then I will explain the next step we can take.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "em_4_quiz",
            type: AssessmentType.quiz,
            title: "Difficult Conversations Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "A useful method in a difficult conversation is:",
          options: [
                  "Matching the customer's anger",
                  "Active listening and confirming what you heard",
                  "Ending the call without explanation",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Active listening and confirmation help diffuse tension.",
        ),
              QuizQuestion(
          question: "A customer demands to know why the fee exists. How do you give the facts?",
          options: [
                  "Debating the customer's character",
                  "Sharing accurate process information in plain language",
                  "Promising anything to stop the emotion",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Share accurate process facts without turning the call into an argument.",
        ),
              QuizQuestion(
          question: "Which behavior makes a difficult conversation worse?",
          options: [
                  "Constructive next-step language",
                  "Sarcasm, blame, or talking over the customer",
                  "Acknowledging the impact first",
                ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Sarcasm, blame, and interrupting raise tension instead of diffusing it.",
        ),
            ],
          ),
          Assessment(
            id: "em_4_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "I understand this has been stressful. Let me confirm the details with you, then I will explain the next step we can take.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "em_final_quiz",
      type: AssessmentType.quiz,
      title: "Empathy Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "An outage cost the customer a day of work. Best reply?",
          options: [
            "Outages happen. We are fixing it.",
            "I am sorry you lost a day of work because of this. Let me help you get back online now.",
            "You can send a complaint if you want.",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Name the impact the customer gave, then offer action.",
        ),
        QuizQuestion(
          question: "The customer is angry and says nobody listens. Best empathy for this call?",
          options: [
            "I understand. Please stop shouting.",
            "I hear that no one has listened so far. I am listening now. Tell me what happened.",
            "That is not true.",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC2'],
          explanation: "The empathy fits the purpose: it acknowledges the feeling and invites the details.",
        ),
        QuizQuestion(
          question: "A customer says this delay ruined my day. Best first response?",
          options: [
            "That is not a big deal.",
            "I understand how frustrating that must be.",
            "Anyway, here is the policy.",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Acknowledge the feeling first.",
        ),
        QuizQuestion(
          question: "A customer asks you to guarantee a same-day fix. Best reply?",
          options: [
            "Promise anything to calm them",
            "Acknowledge feelings and stay honest about next steps",
            "Avoid acknowledging feelings",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Be caring and honest about what you can actually do next.",
        ),
        QuizQuestion(
          question: "Customer is upset about a billing error. Weak response?",
          options: [
            "I am sorry you had to deal with this. Let me review it with you.",
            "Calm down.",
            "Thank you for explaining. I can see why this matters.",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Calm down dismisses the feeling instead of acknowledging it.",
        ),
        QuizQuestion(
          question: "Best order is:",
          options: [
            "Solution first, empathy never",
            "Acknowledge the feeling, then move to help",
            "Argue the policy, then hang up",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1'],
          explanation: "Acknowledge first, then help.",
        ),
        QuizQuestion(
          question: "In a difficult conversation, a strong approach is:",
          options: [
            "Match the customer's anger",
            "Listen, confirm facts, and offer a constructive next step",
            "Use sarcasm to regain control",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Diffuse with listening, facts, and constructive next steps.",
        ),
        QuizQuestion(
          question: "Which method helps diffuse an upset customer?",
          options: [
            "Talking over them until they stop",
            "Active listening, facts, reasoning, and constructive communication",
            "Promising results outside your process",
          ],
          correctIndex: 1,
          elementIds: ['367-E2'],
          criterionIds: ['367-E2-PC1'],
          explanation: "Those methods match professional difficult-conversation practice.",
        ),
        QuizQuestion(
          question: "A customer calls to ask for directions to the nearest branch. They are calm and friendly. Which acknowledgment fits best?",
          options: [
            "I understand how frustrating this must be for you.",
            "Thanks for calling. I can give you the directions now.",
            "Please calm down so I can help you.",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC1', '367-E1-PC2'],
          explanation: "Match the acknowledgment to the purpose of the call. A calm request for directions needs a light, respectful response, not a heavy apology.",
        ),
        QuizQuestion(
          question: "A customer calls to close an account after moving abroad. Which reply fits the purpose of the call?",
          options: [
            "I am sorry for your loss.",
            "I can close the account today. May I verify the details first?",
            "Why would you move abroad?",
          ],
          correctIndex: 1,
          elementIds: ['367-E1'],
          criterionIds: ['367-E1-PC2'],
          explanation: "A practical request needs a calm, practical acknowledgment, not a scripted apology.",
        ),
      ],
    ),
    Assessment(
      id: "em_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "I understand how frustrating that must be.",
    ),
    Assessment(
      id: "em_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "I understand this has been stressful. Let me confirm the details with you, then I will explain the next step we can take.",
    ),
  ],
);
