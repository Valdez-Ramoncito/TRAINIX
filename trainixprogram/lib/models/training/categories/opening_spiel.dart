part of '../training_categories.dart';

final TrainingCategoryData openingSpielCategory = TrainingCategoryData(
    name: "Opening Spiel",
    lessons: [
      Lesson(
        id: "os_1",
        title: "What is an Opening Spiel?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify what an Opening Spiel is and when it is used
- Place the Opening Spiel as the first step of the full call flow
- List why a complete, clear, and short opening matters at the start of the conversation
- Recognize a typical professional length for a spoken opening (about 8 to 12 seconds)

## What is an Opening Spiel?
The Opening Spiel is the short greeting you say the moment you answer a customer's call.
It is the very first thing the customer hears from you.

## Where it sits in the call flow
A complete customer call follows a clear sequence. The Opening Spiel is always step 1:

1. Opening Spiel
2. Identify and clarify the customer's need
3. Resolve or address the need
4. Confirm the customer is satisfied
5. Closing Spiel

You do not skip the opening to jump into account questions or troubleshooting. The opening comes first, every time.

## What is it used for?
It is used to:
- Welcome the customer
- Confirm they reached the right company
- Introduce yourself by name
- Show that you are ready and willing to help

A clear opening spiel makes the customer feel acknowledged right away.

## When is it used?
You use the Opening Spiel every time you answer a call before anything else happens.
It is always the first step of the conversation.

## Why is it needed?
A good opening spiel:
- Creates a positive first impression
- Builds trust quickly
- Sets a professional and helpful tone
- Makes the rest of the call smoother

A weak or missing opening can make the customer feel ignored or unsure from the start.

## Clear, concise, and coherent
A strong opening is:
- Clear: the customer understands who you are and where they called
- Concise: short enough to stay about 8 to 12 seconds when spoken
- Coherent: the parts follow a sensible order (thanks, company, your name, offer of help)

## Required elements
- Courtesy / thanks
- Company or team name
- Your name
- Clear offer of help
- Spoken length about 8 to 12 seconds

## Key Takeaway
The Opening Spiel is short (about 8 to 12 seconds), but it is the first step of every call flow.
Get this right, and you start every conversation on the right foot.

### Example
> Example: Thank you for calling Trainix Support. This is [Your Name]. How may I help you today?

### Second example
> Example: Good evening, thank you for calling Northbank. My name is Ana. How can I help?

### Use case
> Use case: A customer contacts support about a billing question. Your opening still comes first. Welcome them, name the company, say your name, then invite their concern. Do not jump into account questions before the greeting is complete.

### Common pattern
> Pattern: Thank the customer, name the company, say your name, offer help. Keep it under about 12 seconds.

### Weak vs strong
> Weak: Hello? What do you want?
> Strong: Thank you for calling Trainix Support. This is Ana. How may I help you today?
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "os_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Score 75% or higher to pass. Retake is optional after you pass.",
            quizQuestions: [
              QuizQuestion(
                question: "A caller says: Hello, I need help with my bill. What is the correct first move?",
                options: [
                  "Ask for the account number straight away",
                  "Give the full opening: thanks, company, your name, offer of help",
                  "Explain the bill policy first",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "The opening comes first. Then you ask for details.",
        ),
              QuizQuestion(
                question: "When do you use the Opening Spiel?",
                options: [
                  "Only when the customer is angry",
                  "Only at the end of the call",
                  "Every time you answer a call, before anything else",
                ],
                correctIndex: 2,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "It is used every time you answer a call, before anything else.",
        ),
              QuizQuestion(
                question: "Where does the Opening Spiel sit in the full call flow?",
                options: [
                  "After you confirm satisfaction",
                  "As step 1, before identifying the need and resolving it",
                  "Only after troubleshooting is finished",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "The Opening Spiel is step 1 of the call flow, before need identification and resolution.",
        ),
              QuizQuestion(
                question: "The customer already gave the account number. Which risk comes from skipping a full greeting?",
                options: [
                  "The call takes longer",
                  "The caller does not know who answered or what help is available",
                  "The caller cannot hear you",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "The greeting builds trust and names who is helping, not just the account.",
        ),
              QuizQuestion(
                question: "How long should a typical Opening Spiel be?",
                options: [
                  "About 30 to 45 seconds",
                  "About 8 to 12 seconds",
                  "About 1 to 2 minutes",
                ],
                correctIndex: 1,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "A good Opening Spiel is short, usually about 8 to 12 seconds.",
        ),
              QuizQuestion(
                question: "What does a clear, concise, and coherent opening mean?",
                options: [
                  "A long speech with many company slogans",
                  "Easy to understand, short, and ordered in a sensible sequence",
                  "Solving the problem before the customer speaks",
                ],
                correctIndex: 1,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC2'],
          explanation: "Clear means understandable, concise means short, and coherent means the parts are in a sensible order.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "os_2",
        title: "The Standard Formula",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- List the four parts of a professional Opening Spiel in order
- Explain why that order supports a clear and coherent greeting
- Recognize a complete core opening line
- Type the core opening formula accurately

## The Standard Formula
A professional opening spiel follows four clear parts in order.

## The Four Parts
- Thank the customer for calling
- Say the company name
- Introduce yourself by name
- Offer help with a clear question

## Why this order works
Keeping the same order makes the greeting coherent. The customer hears thanks, then who they reached, then who is speaking, then an invitation to share their concern. Skipping or scrambling the parts makes the opening harder to follow.

## Core Version
Thank you for calling [Company Name]. This is [Your Name]. How may I help you today?

## Warmer Version
Good morning, thank you for calling [Company Name]. My name is [Your Name]. How can I assist you today?

## Key Rules
- Keep it under 12 seconds
- Always include your name
- End with an open question
- Sound natural, not robotic
- Stay clear and concise: short words, complete parts, no extra slogans

## Required elements
- Thank the customer for calling
- Say the company name
- Introduce yourself by name
- Offer help with a clear question
- Keep all four parts in order and under about 12 seconds

## Key Takeaway
Master the four parts first. Once they feel automatic, you can adjust the wording slightly while keeping the same structure and the same clear order.

### Example
> Example: Thank you for calling Trainix Support. This is [Your Name]. How may I help you today?

### Second example
> Example: Good morning, thank you for calling Vertex Legal Support. This is Marco. How may I help you?

### Use case
> Use case: You answer a new customer call. Deliver all four parts in order before asking for account details or starting troubleshooting.

### Weak vs strong
> Weak: This is Ana from Trainix. Account number, please.
> Strong: Thank you for calling Trainix Support. This is Ana. How may I help you today?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "os_2_quiz",
            type: AssessmentType.quiz,
            title: "Formula Check",
            instructions: "Check your understanding of the four-part formula.",
            quizQuestions: [
              QuizQuestion(
                question: "Which is the correct order of the four parts?",
                options: [
                  "Name, company, thank you, offer help",
                  "Thank you, company name, your name, offer help",
                  "Offer help, your name, company name, thank you",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "The standard order is thank you, company name, your name, then offer help.",
        ),
              QuizQuestion(
                question: "What should the Opening Spiel end with?",
                options: [
                  "A long company slogan",
                  "An open question offering help",
                  "A full solution to the problem",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "It should end with an open question offering help.",
        ),
              QuizQuestion(
                question: "Why keep the four parts in the same order?",
                options: [
                  "It makes the greeting longer",
                  "It keeps the greeting coherent and easy to follow",
                  "Company policy forbids any other words",
                ],
                correctIndex: 1,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC2'],
          explanation: "A fixed, sensible order keeps the greeting coherent and easy for the customer to follow.",
        ),
            ],
          ),
          Assessment(
            id: "os_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the core opening spiel exactly.",
            typingTargetText:
                "Thank you for calling [Company Name]. This is [Your Name]. How may I help you today?",
          ),
        ],
      ),
      Lesson(
        id: "os_3",
        title: "How to Deliver It Well",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Describe tone, pace, and clarity expectations for an Opening Spiel
- Deliver a complete opening that stays clear and concise
- Deliver a complete opening with steady, professional voice

## How to Deliver It Well
Knowing the words is not enough. How you say them matters just as much.

## Tone
Speak with a warm and professional tone.
Smile while you speak. The customer can hear it in your voice.

## Pace
Speak at a calm and steady speed.
Do not rush. Do not speak too slowly.

## Clarity
Pronounce each word clearly.
Avoid mumbling or trailing off at the end of the sentence.
The customer should understand the company name and your name on the first hearing.

## Conciseness
Stay near 8 to 12 seconds when spoken.
Do not add long slogans or extra sentences before the offer of help.

## Natural Delivery
Practice until the spiel feels natural.
It should sound like a real person greeting someone, not like reading from a script.

## Required elements
- Warm and professional tone
- Calm and steady pace
- Clear words, especially the company name and your name
- About 8 to 12 seconds when spoken
- Natural delivery, not read word for word

## Key Takeaway
A clear structure plus clear, concise delivery creates a strong first impression every time.

### Example
> Example: Thank you for calling Trainix Support. This is Alex. How may I help you today?

### Second example
> Example: Hi, thanks for calling Streamline. This is Joy. What can I do for you today?

### Use case
> Use case: Practice the full opening out loud. Aim for about 8 to 12 seconds, clear words, and a steady pace before the customer speaks.

### Weak vs strong
> Weak: Thank you for calling Trainix Support, this is Ana, we have many services and offers today, so please listen carefully to the options.
> Strong: Thank you for calling Trainix Support. This is Ana. How may I help you today?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "os_3_quiz",
            type: AssessmentType.quiz,
            title: "Delivery Check",
            instructions: "Answer the questions about delivery.",
            quizQuestions: [
              QuizQuestion(
                question: "Why should you smile while delivering the Opening Spiel?",
                options: [
                  "It is required by company policy only",
                  "The customer can hear warmth in your voice",
                  "It makes the call longer",
                ],
                correctIndex: 1,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Customers can hear warmth in your voice when you smile.",
        ),
              QuizQuestion(
                question: "What pace should you use?",
                options: [
                  "As fast as possible",
                  "Very slow and hesitant",
                  "Calm and steady",
                ],
                correctIndex: 2,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC1', '365-E1-PC2'],
          explanation: "Use a calm and steady pace so the greeting is clear.",
        ),
              QuizQuestion(
                question: "Which delivery best supports a clear and concise opening?",
                options: [
                  "Rushing and adding a long slogan",
                  "Clear words, steady pace, and about 8 to 12 seconds",
                  "Mumbling the company name to save time",
                ],
                correctIndex: 1,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC2'],
          explanation: "Clear words, steady pace, and a short length keep the opening clear and concise.",
        ),
            ],
          ),
          Assessment(
            id: "os_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice saying the opening spiel clearly.",
            voiceTargetScript:
                "Thank you for calling Trainix Support. This is Alex. How may I help you today?",
          ),
        ],
      ),
      Lesson(
        id: "os_4",
        title: "Common Mistakes to Avoid",
        order: 4,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify common Opening Spiel mistakes
- Choose better habits after the greeting
- Protect clarity by avoiding rush, skips, and fillers at the start

## Common Mistakes to Avoid
Even small errors at the start of the call can hurt the customer's experience.

## What Not to Do
- Do not rush or speak too fast
- Do not skip your name
- Do not use fillers like um or ah at the beginning
- Do not sound bored or robotic
- Do not add long company slogans
- Do not start solving the problem before the customer has spoken
- Do not skip the opening to jump into account or troubleshooting questions

## Better Habits
- Pause briefly after answering
- Deliver the spiel cleanly
- Keep the four parts in order
- Wait for the customer to respond
- Listen carefully to what they say next

## Required elements
- Do not rush the greeting
- Include your name every time
- No fillers or long slogans
- Do not start solving before the customer speaks
- Wait and listen after the offer of help

## Key Takeaway
Avoiding these mistakes keeps the opening professional, clear, and customer focused. Remember: opening is step 1 of the call flow.

### Example
> Weak: Yeah, what do you need?
> Strong: Thank you for calling Trainix Support. This is [Your Name]. How may I help you today?

### Second example
> Example: Thank you for calling. This is Daniel at TechCare. How can I help?

### Use case
> Use case: You feel rushed. Still deliver all four parts cleanly, then wait and listen. Do not jump into solutions before the customer finishes speaking.

### Weak vs strong
> Weak: Yeah? Who is this?
> Strong: Thank you for calling Trainix Support. This is Ana. How may I help you today?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "os_4_quiz",
            type: AssessmentType.quiz,
            title: "Mistakes Check",
            instructions: "Identify the correct practices.",
            quizQuestions: [
              QuizQuestion(
                question: "An agent says: Northline, hold please. Which required part is missing?",
                options: [
                  "The hold phrase",
                  "The thanks, agent name, and offer of help",
                  "The case number",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "A hold line is not an opening. The caller still needs thanks, your name, and an offer of help.",
        ),
              QuizQuestion(
                question: "What should you do after the Opening Spiel?",
                options: [
                  "Immediately start solving without listening",
                  "Wait for the customer to respond and listen",
                  "Hang up if they do not speak right away",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "Wait for the customer to respond and listen carefully.",
        ),
              QuizQuestion(
                question: "Which habit is better at the start of the call?",
                options: [
                  "Using fillers like um and ah",
                  "Rushing through the greeting",
                  "Delivering the spiel cleanly and clearly",
                ],
                correctIndex: 2,
                elementIds: ['365-E1'],
                criterionIds: ['365-E1-PC2'],
          explanation: "Deliver the spiel cleanly and clearly without fillers or rushing.",
        ),
              QuizQuestion(
                question: "A call starts with a solution before any greeting. Which call flow step was skipped?",
                options: [
                  "Step 4, confirm satisfaction",
                  "Step 1, opening spiel",
                  "Step 6, closing spiel",
                ],
                correctIndex: 1,
                elementIds: ['366-E1'],
                criterionIds: ['366-E1-PC1'],
          explanation: "The opening spiel is step 1. Skipping it leaves the caller without a clear start.",
        ),
            ],
          ),
        ],
      ),
    ],
    finalAssessments: [
        Assessment(
      id: "os_final",
      type: AssessmentType.quiz,
      title: "Opening Spiel Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "Your first words are mumbled. What is the risk?",
          options: [
            "The customer may miss the company name and your name",
            "The call will end faster",
            "The customer will trust you more",
          ],
          correctIndex: 0,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC1'],
          explanation: "Clear speech at the start helps the customer catch who you are and where they called.",
        ),
        QuizQuestion(
          question: "The customer starts talking before you finish the greeting. Best move?",
          options: [
            "Talk over them and finish every word",
            "Let them speak, then give the key parts: company, your name, and offer of help",
            "Skip your name",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Keep the opening complete without talking over the customer.",
        ),
        QuizQuestion(
          question: "Which opening is concise?",
          options: [
            "Thank you for calling Trainix Support, where we value every customer and aim to serve you better each day. How may I assist you?",
            "Thank you for calling Trainix Support. This is Ana. How may I help you today?",
            "Hello. What do you need?",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "The concise opening keeps the needed parts and drops extra words.",
        ),
        QuizQuestion(
          question: "A customer just connected. What should you do first?",
          options: [
            "Ask for their account number immediately",
            "Deliver a clear Opening Spiel",
            "Transfer them without greeting",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Always start with a clear Opening Spiel before account questions or transfers.",
        ),
        QuizQuestion(
          question: "In the full call flow, the Opening Spiel comes:",
          options: [
            "After you resolve the issue",
            "As step 1, before identifying the need and resolving it",
            "Only at the end with the Closing Spiel",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Opening is step 1. Then identify the need, resolve, confirm satisfaction, and close.",
        ),
        QuizQuestion(
          question: "You answered a call and said only Hello. What is missing?",
          options: [
            "Nothing, that is enough",
            "Company name, your name, and offer of help",
            "A full solution",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "A full Opening Spiel includes company name, your name, and an offer of help.",
        ),
        QuizQuestion(
          question: "A trainee rushes the Opening Spiel and skips their name. What should they fix?",
          options: [
            "Speak even faster",
            "Include their name and slow to a clear pace",
            "Remove the offer of help",
          ],
          correctIndex: 1,
          elementIds: ['366-E1', '365-E1'],
          criterionIds: ['366-E1-PC1', '365-E1-PC2'],
          explanation: "Include your name and slow down so the greeting is clear.",
        ),
        QuizQuestion(
          question: "Which quality best describes a strong Opening Spiel?",
          options: [
            "Long, detailed, and full of slogans",
            "Clear, concise, and coherent",
            "Fast enough that the customer cannot interrupt",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A strong opening is clear, concise, and coherent: easy to understand, short, and in a sensible order.",
        ),
        QuizQuestion(
          question: "After the Opening Spiel, the best next action is to:",
          options: [
            "Talk over the customer",
            "Wait and listen to the customer's response",
            "End the call",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Pause and listen so the customer can state their concern.",
        ),
        QuizQuestion(
          question: "Which Opening Spiel is strongest?",
          options: [
            "Yeah what do you need?",
            "Thank you for calling Trainix Support. This is Alex. How may I help you today?",
            "Hold please",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "The strongest version includes thanks, company name, agent name, and an offer of help.",
        ),
      ],
    ),
    Assessment(
      id: "os_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the core opening spiel exactly.",
      typingTargetText:
          "Thank you for calling [Company Name]. This is [Your Name]. How may I help you today?",
    ),
    Assessment(
      id: "os_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the opening spiel clearly.",
      voiceTargetScript:
          "Thank you for calling Trainix Support. This is Alex. How may I help you today?",
    ),
  ],
  );
