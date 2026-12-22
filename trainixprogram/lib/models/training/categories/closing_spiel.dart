part of '../training_categories.dart';

final TrainingCategoryData closingSpielCategory = TrainingCategoryData(
  name: "Closing Spiel",
  lessons: [
      Lesson(
        id: "cs_1",
        title: "What is a Closing Spiel?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify what a Closing Spiel is and when it is used
- Place the Closing Spiel as the last step of the full call flow
- Explain why confirming satisfaction belongs with the close
- List the main parts of a professional close

## What is a Closing Spiel?
The Closing Spiel is the final part of the call where you wrap up the conversation properly.

## Where it sits in the call flow
A complete customer call follows a clear sequence. The Closing Spiel is the last step:

1. Opening Spiel
2. Identify and clarify the customer's need
3. Resolve or address the need
4. Confirm the customer is satisfied
5. Closing Spiel

Confirming satisfaction and the closing often happen together at the end. You do not end the call the moment the fix is done. You check that the customer is clear, then close.

## What it includes
- A short summary of what was done or what happens next
- A check that the customer is satisfied or needs nothing else
- A polite sign off

## Why it matters
A strong closing leaves a professional final impression and reduces follow-up confusion.
It is the last step of the call flow, so skipping it leaves the customer without a clear end.

## Clear, concise, and coherent
A strong close is:
- Clear: the customer understands what was done and what happens next
- Concise: short summary, not a second full troubleshooting speech
- Coherent: summary, then satisfaction check, then polite sign off in that order

## Required elements
- Short summary of resolution or next steps
- Confirm satisfaction or offer of further help
- Polite professional sign off
- Placement: last step of the full call flow

## Key Takeaway
The closing is the last memory the customer has of the interaction. Treat it as the final step of the call flow, not an optional afterthought.

### Example
> Example: I have updated your account. The change should show within 24 hours. Is there anything else I can help you with today? Thank you for calling Trainix Support. Have a good day.

### Second example
> Example: Your case number is 4482. We will text you before noon tomorrow. Thank you for calling.

### Use case
> Use case: The issue is resolved. Before you end, summarize what was done, confirm the customer is satisfied or needs nothing else, then thank them and sign off.

### Weak vs strong
> Weak: Okay, done. Bye.
> Strong: The update is complete. Is there anything else I can help you with today? Thank you for calling Trainix Support.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "cs_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "The Closing Spiel is used:",
          options: [
                  "At the start only",
                  "To wrap up the conversation properly",
                  "Only in chat",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "It wraps up the conversation properly at the end.",
        ),
              QuizQuestion(
          question: "Where does the Closing Spiel sit in the full call flow?",
          options: [
                  "As step 1, before the Opening Spiel",
                  "As the last step, after resolve and confirm satisfaction",
                  "Only in the middle of troubleshooting",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Closing is the last step of the call flow, after resolve and confirm satisfaction.",
        ),
              QuizQuestion(
          question: "It usually includes:",
          options: [
                  "No summary",
                  "Summary, satisfaction or further help check, and polite sign off",
                  "Only a transfer",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Summary, satisfaction or further help check, and polite sign off.",
        ),
              QuizQuestion(
          question: "A strong closing helps:",
          options: [
                  "Increase confusion",
                  "Reduce follow up confusion",
                  "Skip professionalism",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "It reduces follow-up confusion and leaves a professional impression.",
        ),
              QuizQuestion(
          question: "Why confirm satisfaction near the end of the call?",
          options: [
                  "It is optional and never useful",
                  "It checks the customer is clear before you close",
                  "It replaces the Opening Spiel",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Confirming satisfaction checks the customer is clear before you end the call.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "cs_2",
        title: "The Standard Closing Structure",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- List the three parts of a standard closing in order
- Explain why that order supports a clear and coherent close
- Produce a complete closing line in practice

## The Standard Closing Structure
A clear closing usually follows three parts in order.

## The Three Parts
- Summarize the resolution or next steps
- Ask if there is anything else you can help with (satisfaction check)
- Thank the customer and end politely

## Why this order works
The order is coherent. The customer first hears what was done, then gets a chance to raise anything else, then hears a clear sign off. Skipping the middle step ends the call before you confirm they are satisfied.

## Example
I have updated your account and the change should reflect within 24 hours. Is there anything else I can help you with today? Thank you for calling Trainix Support. Have a good day.

## Key Rules
- Keep the summary short and clear
- Always include the further help or satisfaction check
- End with a polite, complete sign off
- Stay concise: do not restart a full troubleshooting speech at the end

## Required elements
- Summarize the resolution or next steps
- Ask if there is anything else you can help with
- Thank the customer and end politely
- Keep the summary short and the sign off complete

## Key Takeaway
A consistent structure keeps closings complete, clear, and professional.

### Example
> Example: Your request is complete. Is there anything else I can help you with today? Thank you for calling Trainix Support. Have a good day.

### Second example
> Example: That refund is now logged. Is there anything else I can help you with today?

### Use case
> Use case: End with a short summary, offer further help, then a polite close. Do not hang up right after the solution without checking for other concerns.

### Weak vs strong
> Weak: That is all. Call us again if you need something.
> Strong: To summarize, your line is active and the bill is corrected. Is there anything else I can help with? Thank you for calling.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "cs_2_quiz",
            type: AssessmentType.quiz,
            title: "Structure Check",
            instructions: "Choose the best answers.",
            quizQuestions: [
              QuizQuestion(
          question: "The first part of a closing is usually:",
          options: [
                  "A random joke",
                  "A short summary of resolution or next steps",
                  "Silence",
                ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Start with a short summary of the resolution or next steps.",
        ),
              QuizQuestion(
          question: "Before ending you should:",
          options: [
                  "Ask if anything else is needed",
                  "Hang up immediately",
                  "Skip thanks",
                ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Ask if there is anything else you can help with.",
        ),
              QuizQuestion(
          question: "Why keep summary, further help check, and sign off in that order?",
          options: [
                  "It makes the close longer for no reason",
                  "It keeps the close coherent and confirms satisfaction before ending",
                  "Company policy bans any other words",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "That order is coherent and confirms the customer is satisfied before you sign off.",
        ),
            ],
          ),
          Assessment(
            id: "cs_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the closing exactly.",
            typingTargetText: "Is there anything else I can help you with today? Thank you for calling. Have a good day.",
          ),
        ],
      ),
      Lesson(
        id: "cs_3",
        title: "Common Closing Mistakes",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- Identify common closing mistakes
- Choose a complete close instead of an abrupt ending
- Protect clarity by confirming satisfaction before sign off

## Common Closing Mistakes
Avoid ending the call too abruptly or too vaguely.

## Mistakes to Avoid
- Ending without checking for other concerns
- Forgetting to summarize next steps
- Sounding rushed at the end
- Using an unclear or incomplete sign off
- Treating the close as optional after the fix is done

## Better Habit
Slow down slightly at the end. Summarize, confirm the customer is satisfied or needs nothing else, then sign off clearly.

## Required elements
- Do not end the call before the satisfaction check
- Summarize next steps before the sign off
- Slow down at the end instead of rushing
- Use a clear and complete sign off

## Key Takeaway
A careful closing prevents unnecessary follow-up contacts. Closing is the last step of the call flow; skipping it leaves the work unfinished from the customer's point of view.

### Example
> Weak: Okay bye.
> Strong: I reset your password. Is there anything else I can help you with today? Thank you for calling Trainix Support. Have a good day.

### Second example
> Example: I have sent the summary to your email. Have a safe trip, and thank you for calling.

### Use case
> Use case: You are ready to end. Slow down slightly, confirm next steps, ask if anything else is needed, then sign off clearly.

### Weak vs strong
> Weak: Okay, bye. You hang up before the customer finishes.
> Strong: Your request is complete. Is there anything else I can help with today? Thank you for calling Trainix Support.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "cs_3_quiz",
            type: AssessmentType.quiz,
            title: "Mistakes Check",
            instructions: "Answer the questions.",
            quizQuestions: [
              QuizQuestion(
          question: "An agent says Okay, bye right after fixing the issue. Which step is missing?",
          options: [
                  "Confirm the fix works and ask if anything else is needed",
                  "Reopen the ticket",
                  "Repeat the whole call",
                ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "A close confirms the fix and checks for other needs before the goodbye.",
        ),
              QuizQuestion(
          question: "A better habit is:",
          options: [
                  "Rush the ending",
                  "Slow down and confirm clarity",
                  "Skip the sign off",
                ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "Slow down at the end and confirm clarity.",
        ),
              QuizQuestion(
          question: "The customer hangs up with no summary and no case number. What risk did the close leave?",
          options: [
                  "The customer may not know what happens next or how to follow up",
                  "The call was too short",
                  "The agent spoke too slowly",
                ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "A close gives a clear end: what was done, what comes next, and how to follow up.",
        ),
            ],
          ),
          Assessment(
            id: "cs_3_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice the closing.",
            voiceTargetScript: "Is there anything else I can help you with today? Thank you for calling. Have a good day.",
          ),
        ],
      ),
  ],
  finalAssessments: [
        Assessment(
      id: "cs_final_quiz",
      type: AssessmentType.quiz,
      title: "Closing Spiel Final Assessment",
      instructions: "Includes knowledge and situation items. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "The customer says the issue is fixed but still sounds unsure. Best close?",
          options: [
            "Say bye and end the call",
            "Summarize the fix, check if anything is unclear, then close politely",
            "Ask them to call again if they are unsure",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "A strong close confirms the result and checks for remaining doubt.",
        ),
        QuizQuestion(
          question: "You promised a callback tomorrow at 10. Which close keeps that clear?",
          options: [
            "Someone will call you soon.",
            "I will call you tomorrow at 10 with the result. Is there anything else I can help with today?",
            "You can call us back anytime.",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "State the exact time and check for further help before you close.",
        ),
        QuizQuestion(
          question: "Which close is concise and complete?",
          options: [
            "So, about the earlier things we discussed, the line is active now and the bill is corrected, and if anything else comes up you can call, thank you.",
            "To recap: your line is active and the bill is corrected. Anything else today? Thank you for calling.",
            "Done. Bye.",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A short recap plus a help check stays concise and coherent.",
        ),
        QuizQuestion(
          question: "Issue resolved. Best close?",
          options: [
            "Bye.",
            "I have updated your account. Is there anything else I can help you with today? Thank you for calling.",
            "I am transferring you for no reason.",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Summarize, check for further help, then thank and end.",
        ),
        QuizQuestion(
          question: "In the full call flow, the Closing Spiel comes:",
          options: [
            "Before the Opening Spiel",
            "As the last step, after resolve and confirm satisfaction",
            "Only in the middle of troubleshooting",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Closing is the last step after resolve and confirm satisfaction.",
        ),
        QuizQuestion(
          question: "You forget to ask if anything else is needed. Risk?",
          options: [
            "No risk",
            "Missed concerns and possible follow-up contacts",
            "Faster customer loyalty always",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Skipping the satisfaction check can miss other concerns and cause follow-up contacts.",
        ),
        QuizQuestion(
          question: "A strong closing includes:",
          options: [
            "Summary, further help offer, polite sign off",
            "No summary and abrupt end",
            "Only a transfer code",
          ],
          correctIndex: 0,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "A strong close summarizes, offers further help, and ends politely.",
        ),
        QuizQuestion(
          question: "Which quality best describes a strong Closing Spiel?",
          options: [
            "Long, detailed, and repeated troubleshooting",
            "Clear, concise, and coherent",
            "As fast as possible with no check for other concerns",
          ],
          correctIndex: 1,
          elementIds: ['365-E1'],
          criterionIds: ['365-E1-PC2'],
          explanation: "A strong close is clear, concise, and coherent.",
        ),
        QuizQuestion(
          question: "Customer still sounds unsure at the end. You should:",
          options: [
            "Hang up faster",
            "Confirm next steps are clear before ending",
            "Ignore it",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Confirm next steps are clear before you end.",
        ),
        QuizQuestion(
          question: "Worst closing habit?",
          options: [
            "Thanking the customer",
            "Ending without checking other concerns",
            "Summarizing the resolution",
          ],
          correctIndex: 1,
          elementIds: ['366-E1'],
          criterionIds: ['366-E1-PC1'],
          explanation: "Ending without checking other concerns is a weak closing habit.",
        ),
      ],
    ),
    Assessment(
      id: "cs_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "Is there anything else I can help you with today? Thank you for calling. Have a good day.",
    ),
    Assessment(
      id: "cs_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "Is there anything else I can help you with today? Thank you for calling. Have a good day.",
    ),
  ],
);
