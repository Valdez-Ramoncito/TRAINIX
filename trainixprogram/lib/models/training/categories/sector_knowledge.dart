part of '../training_categories.dart';

final TrainingCategoryData sectorKnowledgeCategory = TrainingCategoryData(
  name: "Sector Knowledge",
  lessons: [
      Lesson(
        id: "sk_1",
        title: "What is Sector Knowledge?",
        order: 1,
        content: """## Learning objectives
After this lesson, you will be able to:
- Define sector knowledge for a new Call Center agent
- List common sectors trainees may support
- Recognize common concern types and when to direct to the correct support path
- Explain why basics matter before advanced product depth

## What is Sector Knowledge?
Sector knowledge means understanding the products, rules, common issues, and language of the industry you support.

## Why it matters for new agents
Customers expect you to understand their situation quickly.
Strong sector knowledge helps you ask better questions, avoid wrong answers, and sound confident.

## Common sectors in Call Centers
- Finance
- Tech Support
- Healthcare
- Telco

## Common concern types
Across sectors, customers often contact you about:
- Product or billing questions
- Account information
- Troubleshooting
- Complaints

Recognizing the concern type helps you ask better questions and choose the correct process path.

## Correct support path
When the case is outside your tools or authority, direct the customer concern to the correct department or support group. Explain what happens next. Do not invent a fix outside process.

## Required elements
- Use sector-correct terms for the issue type
- Follow sector-safe habits (identity, privacy, escalation)
- Know when to use approved tools instead of guessing
- Direct to the correct support path when needed

## Key Takeaway
You do not need to be an expert on day one. You do need the basics of the sector you handle, and the judgment to escalate or hand off accurately.

### Sample script
> Example: Let me confirm the details for your account so I can help with the correct next step.

### Second example
> Example: We do not handle travel insurance here, but I can give you the right number.

### Use case
> Use case: A new request arrives. Confirm sector-relevant details first, then use the approved process.

### Weak vs strong
> Weak: I am not sure how your industry works, but try restarting.
> Strong: Let me confirm the details for your account so I can help with the correct next step.
""",
        isUnlocked: true,
        assessments: [
          Assessment(
            id: "sk_1_quiz",
            type: AssessmentType.quiz,
            title: "Quick Check",
            instructions: "Answer all questions. Pass mark is 75 percent.",
            quizQuestions: [
              QuizQuestion(
          question: "A finance customer uses the word chargeback. What does sector knowledge let you do?",
          options: [
                  "Recognize the term and follow the correct finance process",
                  "Ignore the term and guess",
                  "Transfer without listening",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Understand products, rules, common issues, and sector language.",
        ),
              QuizQuestion(
          question: "A telco customer says: no signal at home. Why does sector knowledge help here?",
          options: [
                  "It helps you ask better questions and avoid wrong answers",
                  "It replaces empathy",
                  "It removes the need to listen",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "It helps you ask better questions and avoid wrong answers.",
        ),
              QuizQuestion(
          question: "A job list shows finance, telco, healthcare, and retail. What are these?",
          options: [
                  "Common Call Center sectors",
                  "Unrelated sports trivia",
                  "Random hobbies only",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Finance is a common Call Center sector.",
        ),
              QuizQuestion(
          question: "A customer says the app crashes on upload. Which concern type is this?",
          options: [
                  "Troubleshooting",
                  "Only company slogans",
                  "Only sports scores",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Concerns often include billing, account, troubleshooting, and complaints.",
        ),
              QuizQuestion(
          question: "When a case is outside your authority, you should:",
          options: [
                  "Invent a fix to avoid handoff",
                  "Direct the concern to the correct support path and explain next steps",
                  "End the call without explanation",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Accurate direction to the correct support path protects the customer and the process.",
        ),
            ],
          ),
        ],
      ),
      Lesson(
        id: "sk_2",
        title: "Finance Sector Basics",
        order: 2,
        content: """## Learning objectives
After this lesson, you will be able to:
- List common finance support concerns
- Apply identity and privacy habits before sharing account details


## Finance Sector Basics
Finance support often includes banking, cards, payments, loans, and account issues.

## Common customer concerns
- Balance and transaction questions
- Failed payments or transfers
- Card blocks, limits, and access issues
- Fees, statements, and account updates

## What new agents must remember
- Always verify identity before sharing account details
- Never guess on rates, approvals, or legal terms
- Use approved tools and scripts for account actions
- Protect sensitive data at all times

## Useful agent habits
- Confirm the exact transaction or date
- Explain next steps in simple language
- Escalate fraud or high-risk cases quickly

## Required elements
- Verify identity before sharing account details
- Do not guess on rates, approvals, or legal terms
- Use approved tools and scripts
- Escalate fraud or high-risk cases quickly
- Protect sensitive data at all times

## Key Takeaway
In finance, accuracy and privacy matter as much as speed.

### Sample script
> Example: Before I share account details, I need to verify your identity. May I confirm the full name and the last four digits on the card?

### Second example
> Example: The monthly fee is waived if your balance stays above five hundred.

### Use case
> Use case: Apply the sector rule first (identity and privacy), then continue with the solution.

### Weak vs strong
> Weak: Sure, your balance is on the screen, here it is.
> Strong: Before I share account details, I need to verify your identity.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sk_2_quiz",
            type: AssessmentType.quiz,
            title: "Finance Check",
            instructions: "Answer the situation questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Before sharing account details, a finance agent should:",
          options: [
                  "Verify the customer's identity",
                  "Share details immediately",
                  "Ask the customer to guess their own balance",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Always verify identity before sharing account information.",
        ),
              QuizQuestion(
          question: "A customer asks if a loan is approved. You are unsure. Best action?",
          options: [
                  "Guess yes to keep them happy",
                  "Check the approved source or escalate",
                  "Say approval is guaranteed",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Do not guess. Check the approved source or escalate.",
        ),
              QuizQuestion(
          question: "A customer says a transfer left their account but never arrived. What is this?",
          options: [
                  "Failed payments or transfers",
                  "Printer driver install only",
                  "Clinic appointment triage only",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Failed payments and transfers are common finance issues.",
        ),
            ],
          ),
          Assessment(
            id: "sk_2_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the line exactly.",
            typingTargetText: "For your security, I need to verify your identity before we review the account.",
          ),
        ],
      ),
      Lesson(
        id: "sk_3",
        title: "Tech Support Basics",
        order: 3,
        content: """## Learning objectives
After this lesson, you will be able to:
- List common tech support concerns
- Ask diagnostic questions before advanced fixes

## Tech Support Basics
Tech support helps customers with software, devices, apps, logins, and connection issues.

## Common customer concerns
- Cannot log in
- App crashes or errors
- Slow performance
- Setup and configuration problems

## What new agents must remember
- Gather exact error details before solving
- Ask what changed recently
- Follow troubleshooting steps in order
- Do not skip basic checks

## Useful first questions
- What device and app version are you using?
- When did this start?
- What happens when you try the step?
- Are you seeing an error message?

## Required elements
- Gather the exact error and when it started
- Ask what changed recently
- Follow troubleshooting steps in order
- Do not skip basic checks
- Escalate when the fix needs a higher tier

## Key Takeaway
In tech support, clear diagnosis comes before advanced fixes.

### Sample script
> Example: When did this start, and what exact error message do you see?

### Second example
> Example: Your account is active. The login failed because the password expired yesterday.

### Use case
> Use case: Gather device, timing, and error details before advanced troubleshooting.

### Weak vs strong
> Weak: Just reinstall everything.
> Strong: When did this start, and what exact error message do you see?
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sk_3_quiz",
            type: AssessmentType.quiz,
            title: "Tech Support Check",
            instructions: "Answer the situation questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Customer says the app is broken. Best first move?",
          options: [
                  "Jump to advanced reinstall steps",
                  "Gather exact symptoms and error details",
                  "Close the case as device fault",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Gather exact symptoms and error details before advanced fixes.",
        ),
              QuizQuestion(
          question: "A strong tech support habit is:",
          options: [
                  "Skipping basic checks",
                  "Following troubleshooting steps in order",
                  "Guessing without questions",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Follow troubleshooting steps in order.",
        ),
              QuizQuestion(
          question: "Which question helps diagnosis?",
          options: [
                  "When did this start?",
                  "What is your favorite color?",
                  "Can we skip the details?",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Asking when the issue started helps diagnosis.",
        ),
            ],
          ),
          Assessment(
            id: "sk_3_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the line exactly.",
            typingTargetText: "When did this start, and what exact error message do you see?",
          ),
        ],
      ),
      Lesson(
        id: "sk_4",
        title: "Healthcare Sector Basics",
        order: 4,
        content: """## Learning objectives
After this lesson, you will be able to:
- Apply privacy and identity checks in healthcare support
- Stay within approved support scope (no clinical advice)

## Healthcare Sector Basics
Healthcare support may include appointments, billing, insurance status, records access, and general service guidance.

## Common customer concerns
- Appointment scheduling or changes
- Billing and coverage questions
- Portal login and records access
- Follow-up on service requests

## What new agents must remember
- Protect patient privacy at all times
- Verify identity before discussing personal information
- Do not give medical advice unless you are trained and authorized
- Use approved processes for records and escalation

## Important boundary
Agents support service processes.
Clinical decisions belong to qualified healthcare professionals.

## Required elements
- Verify identity before discussing personal information
- Protect patient privacy at all times
- Stay within approved support scope
- Do not give clinical advice
- Use approved processes for records and escalation

## Key Takeaway
In healthcare, privacy and correct process come first.

### Sample script
> Example: For privacy, I need to verify your identity before we discuss account details.

### Second example
> Example: Only your care team can open the record. The front desk cannot see the notes.

### Use case
> Use case: Protect identity and privacy first, then help with scheduling or account process only within approved scope.

### Weak vs strong
> Weak: Here is the patient record without checks.
> Strong: For privacy, I need to verify your identity before we discuss account details.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sk_4_quiz",
            type: AssessmentType.quiz,
            title: "Healthcare Check",
            instructions: "Answer the situation questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Before discussing personal health account details, you should:",
          options: [
                  "Verify identity",
                  "Share details immediately",
                  "Post details in chat history publicly",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Verify identity to protect privacy.",
        ),
              QuizQuestion(
          question: "A customer asks which treatment they should choose. Best action?",
          options: [
                  "Give personal medical advice",
                  "Stay within approved support scope and direct them to the right channel",
                  "Guess based on online trends",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Stay in approved support scope; do not give unauthorized medical advice.",
        ),
              QuizQuestion(
          question: "A patient calls to move next week's appointment. What is this?",
          options: [
                  "Appointment scheduling",
                  "GPU driver overclocking",
                  "Loan interest compounding only",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Appointment scheduling is a common healthcare support request.",
        ),
            ],
          ),
          Assessment(
            id: "sk_4_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the line exactly.",
            typingTargetText: "For privacy, I need to verify your identity before we discuss account details.",
          ),
        ],
      ),
      Lesson(
        id: "sk_5",
        title: "Telco Sector Basics",
        order: 5,
        content: """## Learning objectives
After this lesson, you will be able to:
- Confirm the affected service before troubleshooting
- Check known outages early in telco support

## Telco Sector Basics
Telco support covers mobile, internet, billing plans, outages, and service activation issues.

## Common customer concerns
- No signal or slow internet
- Plan, promo, and billing questions
- SIM, device, or account activation
- Outage checks and service restoration

## What new agents must remember
- Confirm the affected number or account first
- Check for known outages before long troubleshooting
- Explain plan details using simple language
- Set clear expectations on restoration timelines

## Useful first checks
- Which number or account is affected?
- Is this mobile data, calls, or home internet?
- When did the issue start?
- Are nearby services also affected?

## Required elements
- Confirm the affected number or account
- Check for known outages early
- Explain plan details in simple language
- Set clear expectations on restoration time
- Escalate network incidents to the right team

## Key Takeaway
In telco, identify the service and check known issues early.

### Sample script
> Example: Let me confirm the affected number and check if there is a known outage in your area.

### Second example
> Example: The line moves on the 14th. You keep the same number and the same router.

### Use case
> Use case: Confirm the service and check known outages before long device troubleshooting.

### Weak vs strong
> Weak: Restart everything, it always works.
> Strong: Let me confirm the affected number and check if there is a known outage in your area.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sk_5_quiz",
            type: AssessmentType.quiz,
            title: "Telco Check",
            instructions: "Answer the situation questions.",
            quizQuestions: [
              QuizQuestion(
          question: "Customer reports no internet. Strong first step?",
          options: [
                  "Confirm the account and check for known outages",
                  "Cancel the plan immediately",
                  "Ignore the timeline",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Confirm the account and check for known outages first.",
        ),
              QuizQuestion(
          question: "A customer says calls drop at home every evening. What is this concern?",
          options: [
                  "Slow internet or no signal",
                  "Surgical scheduling only",
                  "Credit card chip manufacturing only",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "No signal or slow internet is a common telco issue.",
        ),
              QuizQuestion(
          question: "When explaining plan details, you should:",
          options: [
                  "Use simple clear language",
                  "Use only internal codes",
                  "Avoid confirming the affected number",
                ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Use simple clear language customers can follow.",
        ),
            ],
          ),
          Assessment(
            id: "sk_5_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "Let me confirm the affected number and check if there is a known outage in your area.",
          ),
        ],
      ),
      Lesson(
        id: "sk_6",
        title: "Using Knowledge and Knowing Limits",
        order: 6,
        content: """## Learning objectives
After this lesson, you will be able to:
- Explain sector knowledge in simple terms
- Escalate when a case is outside your authority

## Using Knowledge and Knowing Limits
Sector knowledge should help the customer, not overwhelm them.

## Good habits
- Explain in simple terms
- Connect knowledge to the customer's exact issue
- Avoid long policy dumps
- Check understanding

## Know your limits
- Do not guess on regulated or high-risk topics
- Use approved tools and knowledge bases
- Escalate when the case is outside your authority
- Protect sensitive information in every sector
- Direct the customer to the correct department or support group when that is the process path

## Escalation and handoff examples
- Suspected fraud in finance
- Clinical advice requests in healthcare
- Repeated failed technical fixes that need higher tier support
- Network incidents that need specialized teams

## Accurate direction
Providing the right path is part of good sector handling. Tell the customer what you can do, what needs a specialist, and what happens next.

## Required elements
- Explain sector terms in simple language
- Connect the knowledge to the customer's exact issue
- Avoid long policy dumps
- Do not guess on regulated or high-risk topics
- Escalate when the case is outside your authority
- Tell the customer what happens next

## Key Takeaway
Strong agents use knowledge clearly, stay in scope, and direct concerns to the correct support path when required.

### Sample script
> Example: This needs a specialist review. I will escalate it and share what happens next.

### Second example
> Example: I can answer the billing part. A technician will call you about the wiring.

### Use case
> Use case: The request is outside your authority. Escalate instead of guessing.

### Weak vs strong
> Weak: I will just approve it myself.
> Strong: This needs a specialist review. I will escalate it and share what happens next.
""",
        isUnlocked: false,
        assessments: [
          Assessment(
            id: "sk_6_quiz",
            type: AssessmentType.quiz,
            title: "Limits Check",
            instructions: "Answer the situation questions.",
            quizQuestions: [
              QuizQuestion(
          question: "You are unsure about a high-risk finance case. Best action?",
          options: [
                  "Guess to avoid escalation",
                  "Use approved sources or escalate",
                  "Invent a policy",
                ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Use approved sources or escalate. Do not invent answers.",
        ),
              QuizQuestion(
          question: "When sharing sector knowledge, avoid:",
          options: [
                  "Simple relevant explanation",
                  "Long unrelated policy dumps",
                  "Checking understanding",
                ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Avoid long unrelated policy dumps.",
        ),
              QuizQuestion(
          question: "A good escalation example is:",
          options: [
                  "Suspected fraud",
                  "A simple greeting question",
                  "Asking for the customer's preferred language only",
                ],
          correctIndex: 0,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Suspected fraud should be escalated.",
        ),
        QuizQuestion(
          question: "You take a complaint about a wrong bill. Which record keeps the case usable for the next agent?",
          options: [
            "A note that says customer complained",
            "The bill amount, the disputed charge, the action taken, and the next step with a date",
            "The customer name only",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "Accurate capture means the next agent can act without calling the customer again.",
        ),
        QuizQuestion(
          question: "A caller gives a new phone number for a callback. What should you record?",
          options: [
            "The full new number, the callback date and time, and the reason",
            "Only the last four digits",
            "Only that a callback is planned",
          ],
          correctIndex: 0,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "The record must hold what the next action needs: the number, the time, and the reason.",
        ),
            ],
          ),
          Assessment(
            id: "sk_6_typing",
            type: AssessmentType.typing,
            title: "Typing Practice",
            instructions: "Type the line exactly.",
            typingTargetText: "Based on your account type, here is what applies in this case.",
          ),
          Assessment(
            id: "sk_6_voice",
            type: AssessmentType.voice,
            title: "Voice Practice",
            instructions: "Practice this line clearly.",
            voiceTargetScript: "Based on your account type, here is what applies in this case.",
          ),
        ],
      ),
  ],
  finalAssessments: [
    Assessment(
      id: "sk_final_quiz",
      type: AssessmentType.quiz,
      title: "Sector Knowledge Final Assessment",
      instructions: "Includes sector situations across finance, tech, healthcare, and telco. Pass mark is 75 percent.",
      quizQuestions: [
        QuizQuestion(
          question: "A case needs a specialist team. Best action?",
          options: [
            "Guess a solution to keep the call short",
            "Direct the customer to the correct support path and explain what happens next",
            "Refuse to explain anything",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Accurate direction to the correct support path is required when the case is outside your authority.",
        ),
        QuizQuestion(
          question: "Finance customer asks for full account details with no verification. You should:",
          options: [
            "Share the details immediately",
            "Verify identity first",
            "Post the details in public chat",
          ],
          correctIndex: 1,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "In sensitive sectors, verify first and never guess. Correct choice: Verify identity first",
        ),
        QuizQuestion(
          question: "Tech customer says the app is broken. Best first move?",
          options: [
            "Gather exact symptoms and error details",
            "Reinstall everything with no questions",
            "Close as unsolvable",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Gather symptoms first, then follow troubleshooting in order. Correct choice: Gather exact symptoms and error details",
        ),
        QuizQuestion(
          question: "Healthcare customer asks which treatment to choose. Best response path?",
          options: [
            "Give personal medical advice",
            "Stay in approved support scope and route correctly",
            "Guess based on social media",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "Protect privacy and stay within approved support scope. Correct choice: Stay in approved support scope and route correctly",
        ),
        QuizQuestion(
          question: "Telco customer has no internet. Strong early step?",
          options: [
            "Confirm account and check known outages",
            "Ignore the affected number",
            "Cancel service immediately",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC2'],
          explanation: "Explain solutions clearly and confirm the outcome. Correct choice: Confirm account and check known outages",
        ),
        QuizQuestion(
          question: "You hit a case outside your authority. Best action?",
          options: [
            "Escalate using the approved process",
            "Invent an answer",
            "End the call without help",
          ],
          correctIndex: 0,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC3'],
          explanation: "The correct answer is: Escalate using the approved process",
        ),
        QuizQuestion(
          question: "Across all sectors, sensitive information should be:",
          options: [
            "Protected and shared only after proper verification",
            "Shared freely",
            "Guessed when missing",
          ],
          correctIndex: 0,
          elementIds: ['366-E2'],
          criterionIds: ['366-E2-PC1'],
          explanation: "Use sector knowledge clearly and escalate when required. Correct choice: Protected and shared only after proper verification",
        ),
        QuizQuestion(
          question: "After a call, which note meets the capture standard?",
          options: [
            "Customer called. Done.",
            "Verified identity. Duplicate charge of 1,200 on card ending 4412. Refund request sent, reference 88213. Customer asked for a callback on Friday.",
            "Customer was upset about money.",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "A useful record states what was verified, what was found, what was done, and what comes next.",
        ),
        QuizQuestion(
          question: "Which detail belongs in the account record after a billing call?",
          options: [
            "The amount, the date, and what the customer reported",
            "Only the customer's first name",
            "Your opinion of the customer",
          ],
          correctIndex: 0,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "A record needs the facts another agent can act on.",
        ),
        QuizQuestion(
          question: "You promise a callback for Friday. Where should that promise be recorded?",
          options: [
            "Nowhere, you will remember it",
            "In the case record with the date and the reason",
            "In a personal note outside the system",
          ],
          correctIndex: 1,
          elementIds: ['366-E3'],
          criterionIds: ['366-E3-PC1'],
          explanation: "A promise in the record lets the next agent keep it.",
        ),
      ],
    ),
    Assessment(
      id: "sk_final_typing",
      type: AssessmentType.typing,
      title: "Final Typing Practice",
      instructions: "Type the key phrase exactly.",
      typingTargetText: "For your security, I need to verify your identity before we review the account.",
    ),
    Assessment(
      id: "sk_final_voice",
      type: AssessmentType.voice,
      title: "Final Voice Practice",
      instructions: "Practice the key phrase clearly.",
      voiceTargetScript: "Let me confirm the affected number and check if there is a known outage in your area.",
    ),
  ],
);
