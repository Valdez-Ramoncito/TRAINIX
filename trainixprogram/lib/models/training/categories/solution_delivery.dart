part of '../training_categories.dart';

final TrainingCategoryData solutionDeliveryCategory = TrainingCategoryData(
  name: "Solution Delivery",
  lessons: [
      Lesson(
        id: "sd_1",
        title: "What is Solution Delivery?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define solution delivery in customer support
- Place it in the call flow after the need is identified
- List the key elements of a clear solution
- Explain why a correct fix must still be easy to follow

## What is Solution Delivery?
Solution delivery is explaining and applying the fix in a clear and helpful way, or directing the customer to the correct support path when that is what the process requires.

## Where it sits in the call flow
1. Opening Spiel
2. Identify and clarify the customer's need
3. Resolve or address the need (this skill)
4. Confirm the customer is satisfied
5. Closing Spiel

You deliver a solution only after the need is identified and confirmed. Jumping to a fix too early is a problem identification failure, not strong solution delivery.

## Goal
Help the customer understand what will happen, what they need to do if anything, and when the path is a transfer or specialist handoff instead of a self-serve fix.

## Required elements
- Clear next step or resolution
- In-scope guidance only (do not invent policy or unauthorized advice)
- Steps ordered so the customer can follow
- Accurate direction to the correct support path when needed
- Check understanding when needed

## Key Takeaway
A good solution is not only correct. It is also clear, in scope, and easy for the customer to follow.

### Example
> Example: I will walk you through two short steps. First we will verify the account. Then we will apply the update.

### Second example
> Example: First, turn the router off. Tell me when the lights go out.

### Use case
> Use case: You know the fix. Explain the action, the expected time, and what the customer should see when it works.

### Weak vs strong
> Weak: Just do the usual reset stuff.
> Strong: I will walk you through two short steps. First we will verify the account. Then we will apply the update.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "sd_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "Solution delivery is about:",
          options: [
                  "Hiding steps",
                  "Explaining and applying the fix clearly, or directing to the correct path",
                  "Avoiding confirmation",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Explain and apply the fix clearly, or direct the customer accurately when a handoff is required.",
        ),
              QuizQuestion(
          question: "Where does solution delivery sit in the call flow?",
          options: [
                  "Before the Opening Spiel",
                  "After the need is identified, before the final close",
                  "Only after Closing",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Resolve the need after identification and before the satisfaction check and close.",
        ),
              QuizQuestion(
          question: "A key element is:",
          options: [
                  "Unclear jargon",
                  "Simple ordered steps and in-scope guidance",
                  "No expectations",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Simple ordered steps and staying in scope make the solution usable.",
        ),
              QuizQuestion(
          question: "A good solution should be:",
          options: [
                  "Correct and easy to follow",
                  "Long and complex",
                  "Secret",
                ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "It should be correct and easy for the customer to follow.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "sd_2",
        title: "Explaining Solutions Clearly",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- Break a fix into small clear steps
- Provide accurate information and directions the customer can follow
- Carry out written and verbal instructions accurately
- Check understanding during the explanation
- Stay within process limits

## Explaining Solutions Clearly
Customers should never feel lost while you explain the fix.

## Best Practices
- Use simple language
- Break steps into small parts
- Give accurate information (what happens, what to expect, what to do)
- Check understanding after key steps
- Avoid unnecessary jargon
- Do not invent policy or guarantees outside your process

## Carrying out instructions
Customers and your own team give instructions in writing and by voice. Carry them out exactly.
- Read the instruction back in order when it has more than one step
- Confirm names, numbers, and dates before you act
- Do the steps in the order given
- Report what you did and what is still open

## When the correct path is a handoff
Sometimes the right solution is to direct the customer concern to the correct department or support group. Explain why, what will happen next, and what the customer should prepare if needed.

## Required elements
- Give the steps in the order the customer will use them
- Use short sentences and common words
- Say what the customer must do, if anything
- Stay within approved scope and policy
- Explain the handoff when a specialist must take over

## Key Takeaway
Clear explanations and accurate directions reduce confusion and repeat contacts.

### Example
> Example: I will reset the service on your line now. This usually takes about two minutes, then we will test together.

### Second example
> Example: It works like a door key. The code opens the account once.

### Use case
> Use case: Explain the action, the expected time, and what the customer should see when it works. If your team cannot complete it, explain the correct support path clearly.

### Weak vs strong
> Weak: Apply the backend patch after policy validation.
> Strong: I will reset the service on your line now. This usually takes about two minutes, then we will test together.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sd_2_quiz",
            type: AssessmentType.quiz,
            title: "Clarity Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "When explaining a solution you should:",
          options: [
                  "Use heavy jargon",
                  "Break steps into small parts",
                  "Skip checks",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Break the fix into small clear parts.",
        ),
              QuizQuestion(
          question: "Checking understanding helps:",
          options: [
                  "Confuse the customer",
                  "Keep the customer aligned",
                  "Avoid resolution",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "It keeps the customer aligned during the explanation.",
        ),
              QuizQuestion(
          question: "If your process says another team must finish the request, you should:",
          options: [
                  "Invent a fix outside your process",
                  "Direct the customer to the correct support path and explain what happens next",
                  "End the call without explanation",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Accurate direction to the correct support path is part of providing information and directions.",
        ),
              QuizQuestion(
          question: "A customer says: cancel the add-on, keep my main plan, and email the confirmation. What should you do first?",
          options: [
                  "Do the first step and skip the rest",
                  "Read the three instructions back in order and confirm them",
                  "Ask the customer to repeat the whole request",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Instructions with more than one step are read back in order and confirmed before you act.",
        ),
            ],
          ),
          Assessment(
            id: "sd_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the explanation exactly.",
            typingTargetText: "I will walk you through two short steps. First we will verify the account. Then we will apply the update.",
          ),
        ],
      ),
      Lesson(
        id: "sd_3",
        title: "Confirming the Resolution",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Confirm that the issue is resolved or that next steps are clear
- Use simple check questions after the fix
- Connect confirmation to the later satisfaction check and close

## Confirming the Resolution
After providing the solution, confirm that it worked or that the next steps are clear.

## Useful Closing Checks
- Does that resolve the issue for you?
- Are the next steps clear?
- Is there anything else related to this that you need help with?

## Why this matters
Confirmation shows you own the result. It also prepares the final satisfaction check and Closing Spiel so the call ends cleanly.

## Capture and accuracy
When process requires notes or records, capture what was done and what the customer agreed next steps are. Accuracy here protects the customer if they call again.

## Required elements
- Summarize what was done
- Ask the customer to confirm the issue is resolved
- Check that details such as IDs and amounts are correct
- Record the outcome accurately
- Offer further help before the close

## Key Takeaway
Confirmation closes the loop and shows ownership of the result before you move to the full close.

### Example
> Example: Does that resolve the issue for you, or is there anything else related to this that you need help with?

### Second example
> Example: Please try the login again now. Did the page load this time?

### Use case
> Use case: The fix is done. Confirm success or next steps before you move to a full close.

### Weak vs strong
> Weak: All done.
> Strong: Does that resolve the issue for you, or is there anything else related to this that you need help with?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sd_3_quiz",
            type: AssessmentType.quiz,
            title: "Resolution Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "After delivering a solution you should:",
          options: [
                  "Hang up immediately",
                  "Confirm resolution or next steps",
                  "Avoid questions",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Confirm resolution or that next steps are clear.",
        ),
              QuizQuestion(
          question: "Confirmation shows:",
          options: [
                  "Ownership of the result",
                  "That you are unsure",
                  "That the call failed",
                ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "It shows ownership of the result.",
        ),
              QuizQuestion(
          question: "Your process requires a short note before you close. Which note is best?",
          options: [
                  "Customer called. Fixed.",
                  "Payment failed on the card ending 4412. Card updated and the customer confirmed the change shows within 24 hours.",
                  "Customer was difficult. Nothing done.",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "A good note records the issue, the action taken, and the confirmed next step.",
        ),
        QuizQuestion(
          question: "A written instruction says: confirm the address before you book the courier pickup. The caller wants it booked now. Best action?",
          options: [
            "Confirm the address first, then book the pickup",
            "Book now and confirm later",
            "Skip the address to save time",
          ],
          correctIndex: 0,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Written steps stay in order, even when the caller asks to hurry.",
        ),
        QuizQuestion(
          question: "A caller says: send the summary by text, not email. What follows that spoken instruction?",
          options: [
            "Send it by email and by text",
            "Send the summary by text and record the choice",
            "Do nothing and hope they forget",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Carrying out a verbal instruction means using the stated channel and recording it.",
        ),
            ],
          ),
          Assessment(
            id: "sd_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this check.",
            voiceTargetScript: "Does that resolve the issue for you? Are the next steps clear?",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "sd_final_quiz",
      type: AssessmentType.quiz,
      title: "Solution Delivery Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "After the fix, your process requires a record of the call. Which note is complete?",
          options: [
            "Called about app. Fixed.",
            "Customer could not log in. Reset the password, confirmed the login worked, and noted the ticket number.",
            "Customer was rude. No action.",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "A complete record states the issue, the action, and the confirmed result.",
        ),
        QuizQuestion(
          question: "You have a two-step fix. Best delivery?",
          options: [
            "Do everything silently",
            "Explain the steps in simple order and check understanding",
            "Use heavy jargon quickly",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Explain the steps in simple order and check understanding.",
        ),
        QuizQuestion(
          question: "In the call flow, resolving the need comes:",
          options: [
            "Before Opening",
            "After the need is identified, before the final close",
            "Only during the Closing Spiel",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Resolve after identify/clarify and before the satisfaction check and close.",
        ),
        QuizQuestion(
          question: "Customer seems lost during your explanation. You should:",
          options: [
            "Talk faster",
            "Pause and check understanding",
            "Skip the rest",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Pause and check understanding so the customer can follow.",
        ),
        QuizQuestion(
          question: "After applying a fix, you should:",
          options: [
            "Hang up immediately",
            "Confirm whether the issue is resolved or next steps are clear",
            "Avoid questions",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Confirm resolution or that next steps are clear.",
        ),
        QuizQuestion(
          question: "When another team must finish the request, best action?",
          options: [
            "Promise a result you cannot deliver",
            "Direct the customer to the correct support path and explain next steps",
            "Refuse to explain anything",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Accurate direction to the correct support path is part of providing information and directions.",
        ),
        QuizQuestion(
          question: "Clear solution delivery reduces:",
          options: [
            "Repeat contacts and confusion",
            "Customer trust",
            "Accuracy",
          ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Clear delivery reduces repeat contacts and confusion.",
        ),
        QuizQuestion(
          question: "Best explanation style?",
          options: [
            "First we will verify the account. Then we will apply the update.",
            "Do the thing then the other thing somehow.",
            "It is complicated.",
          ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Ordered, simple steps are the strong style.",
        ),
        QuizQuestion(
          question: "Your team lead writes: Ask the customer to restart the router, then call back if the light stays red. Which action follows that written instruction?",
          options: [
            "Skip the restart and promise a fix",
            "Walk the customer through the restart, then book the callback if the light stays red",
            "Transfer without reading the note",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Carrying out written instructions accurately means following each step in order.",
        ),
        QuizQuestion(
          question: "A written note says: verify the account before any change. The customer asks you to skip it. Best action?",
          options: [
            "Skip it because the customer asked",
            "Follow the written step and verify first",
            "Make the change and verify later",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Written process steps stay in force even when the customer asks to skip them.",
        ),
        QuizQuestion(
          question: "The customer says: email me, do not call. What follows that spoken instruction?",
          options: [
            "Call twice to confirm",
            "Use email only and note the preference",
            "Ignore the request and call",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC2'],
          explanation: "Carrying out a verbal instruction means acting on the stated preference and recording it.",
        ),
      ],
    ),
    Assessment(
      id: "sd_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "I will walk you through two short steps. First we will verify the account. Then we will apply the update.",
    ),
    Assessment(
      id: "sd_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "I will walk you through two short steps. First we will verify the account. Then we will apply the update.",
    ),
  ],
);
