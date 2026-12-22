part of 'training_categories.dart';

final List<Assessment> grandFinalAssessments = [
  Assessment(
    id: "gf_quiz",
    type: AssessmentType.quiz,
    title: "Grand Final Quiz",
    instructions:
        "This is a mixed final across all categories. Some items combine more than one skill. Pass mark is 75 percent.",
    quizQuestions: [
      QuizQuestion(
        question:
            "A customer just connected and sounds rushed. What should you do first?",
        options: [
          "Skip the greeting and ask for the account number",
          "Deliver a clear Opening Spiel, then listen",
          "Transfer immediately without greeting",
        ],
        correctIndex: 1,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "Every call still starts with a proper Opening Spiel, then you listen to the concern.",
      ),
      QuizQuestion(
        question:
            "A customer wants a feature you cannot provide. Which response best uses positive scripting?",
        options: [
          "We cannot do that.",
          "That is impossible on your plan.",
          "I cannot enable that feature, but here is what we can do instead.",
        ],
        correctIndex: 2,
        elementIds: ['367-E2'],
        criterionIds: ['367-E2-PC1'],
        explanation:
            "Positive scripting states the limit honestly and offers a helpful alternative.",
      ),
      QuizQuestion(
        question: "A customer says this delay ruined my week. Best first move?",
        options: [
          "Jump straight to policy without acknowledgment",
          "Acknowledge the frustration, then move to help",
          "Tell them it is not a big issue",
        ],
        correctIndex: 1,
        elementIds: ['367-E1'],
        criterionIds: ['367-E1-PC1'],
        explanation:
            "Empathy comes first. Acknowledge the feeling, then guide the next step.",
      ),
      QuizQuestion(
        question:
            "You already know a likely fix, but the customer is still explaining. What should you do?",
        options: [
          "Interrupt with the solution",
          "Let them finish, then confirm understanding",
          "Change the topic to save time",
        ],
        correctIndex: 1,
        elementIds: ['365-E2'],
        criterionIds: ['365-E2-PC1'],
        explanation:
            "Active listening means letting them finish and confirming the issue before solving.",
      ),
      QuizQuestion(
        question:
            "Customer says the app is broken. Which action shows strong problem identification?",
        options: [
          "Assume the device is old and close the case",
          "Ask clarifying questions to find what exactly fails",
          "Offer a random workaround with no diagnosis",
        ],
        correctIndex: 1,
        elementIds: ['366-E2'],
        criterionIds: ['366-E2-PC1'],
        explanation:
            "Gather symptoms and clarify the real failure before choosing a fix.",
      ),
      QuizQuestion(
        question: "You have a two-step fix. How should you deliver it?",
        options: [
          "Explain both steps clearly and check understanding",
          "Do the steps silently without explanation",
          "Use heavy jargon as fast as possible",
        ],
        correctIndex: 0,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "Clear solution delivery uses simple steps and confirms the customer can follow.",
      ),
      QuizQuestion(
        question:
            "In chat, a customer asks when a refund will appear. Which reply is clearest?",
        options: [
          "Soon.",
          "Later maybe.",
          "Your refund has been processed. You should see it in 3 to 5 business days.",
        ],
        correctIndex: 2,
        elementIds: ['365-E1'],
        criterionIds: ['365-E1-PC2'],
        explanation:
            "Specific timing is clearer than vague words like soon or later.",
      ),
      QuizQuestion(
        question:
            "A finance customer asks for account details with no verification. Best action?",
        options: [
          "Share the details immediately to be helpful",
          "Verify identity first",
          "Guess the details from memory",
        ],
        correctIndex: 1,
        elementIds: ['366-E2'],
        criterionIds: ['366-E2-PC1'],
        explanation:
            "In finance, verify identity before sharing sensitive account information.",
      ),
      QuizQuestion(
        question:
            "A healthcare customer asks which treatment to choose. Best response path?",
        options: [
          "Give personal medical advice",
          "Stay within approved support scope and route them correctly",
          "Guess based on online trends",
        ],
        correctIndex: 1,
        elementIds: ['366-E3'],
        criterionIds: ['366-E3-PC3'],
        explanation:
            "Healthcare support protects privacy and does not give unauthorized clinical advice.",
      ),
      QuizQuestion(
        question: "A telco customer has no internet. Strong early step?",
        options: [
          "Confirm the account and check for known outages",
          "Cancel the plan immediately",
          "Ignore the affected number",
        ],
        correctIndex: 0,
        elementIds: ['366-E2'],
        criterionIds: ['366-E2-PC2'],
        explanation:
            "Confirm the service and check known outages before long troubleshooting.",
      ),
      QuizQuestion(
        question: "The issue is resolved. Which closing is strongest?",
        options: [
          "Bye.",
          "I have updated your account. Is there anything else I can help you with today? Thank you for calling.",
          "I am transferring you for no reason.",
        ],
        correctIndex: 1,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "A strong close summarizes, offers further help, and ends politely.",
      ),
      QuizQuestion(
        question:
            "You are explaining refund steps and the customer asks you to slow down. You should:",
        options: [
          "Continue at the same speed",
          "Slow to a calm steady pace and check understanding",
          "Speak faster to finish sooner",
        ],
        correctIndex: 1,
        elementIds: ['365-E1'],
        criterionIds: ['365-E1-PC1', '365-E1-PC2'],
        explanation:
            "Pace should stay calm and steady, especially on important steps.",
      ),
      QuizQuestion(
        question:
            "A customer asks you to repeat a reference number. Best action?",
        options: [
          "Say it faster once",
          "Repeat it slowly and clearly",
          "Refuse to repeat it",
        ],
        correctIndex: 1,
        elementIds: ['365-E1'],
        criterionIds: ['365-E1-PC2'],
        explanation: "Clear pronunciation reduces repeats and frustration.",
      ),
      QuizQuestion(
        question: "You need a second to check a screen. Best choice?",
        options: [
          "Fill the silence with um and uh",
          "Use a short silent pause, then respond",
          "Say you know like basically while thinking",
        ],
        correctIndex: 1,
        elementIds: ['365-E1'],
        criterionIds: ['365-E1-PC1', '365-E1-PC2'],
        explanation:
            "A short clean pause sounds more professional than filler words.",
      ),
      QuizQuestion(
        question:
            "A customer is upset about a repeated billing error. Best tone?",
        options: [
          "Calm and steady",
          "Sharp and defensive",
          "Playful and casual",
        ],
        correctIndex: 0,
        elementIds: ['367-E2'],
        criterionIds: ['367-E2-PC2'],
        explanation: "With upset customers, keep a calm professional tone.",
      ),
      QuizQuestion(
        question:
            "An upset customer wants a fee waived, but policy does not allow it. Which response best combines empathy and positive scripting?",
        options: [
          "No. Policy is policy.",
          "I understand this fee is frustrating. I cannot waive it, but I can review the options that are available.",
          "Sure, I will waive anything you want.",
        ],
        correctIndex: 1,
        elementIds: ['367-E1', '367-E2'],
        criterionIds: ['367-E1-PC1', '367-E2-PC1'],
        explanation:
            "Acknowledge the feeling, stay honest about limits, and offer what you can do.",
      ),
      QuizQuestion(
        question:
            "You confirmed the issue, explained the fix, and the customer still sounds unsure. Best next step before ending?",
        options: [
          "Hang up quickly",
          "Confirm the next steps are clear and ask if anything else is needed",
          "Skip the closing to save time",
        ],
        correctIndex: 1,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "Confirm clarity and offer further help before a professional close.",
      ),
      QuizQuestion(
        question:
            "A case is outside your authority and may involve fraud risk. Best action?",
        options: [
          "Invent an answer to avoid escalation",
          "Use the approved escalation process",
          "Ignore the risk signs",
        ],
        correctIndex: 1,
        elementIds: ['366-E3'],
        criterionIds: ['366-E3-PC3'],
        explanation:
            "Escalate high-risk or out-of-scope cases through approved channels.",
      ),
      QuizQuestion(
        question:
            "The customer described several symptoms. Best problem identification step before solving?",
        options: [
          "Start random resets immediately",
          "Paraphrase the main issue in one sentence and confirm it is correct",
          "Transfer without confirming anything",
        ],
        correctIndex: 1,
        elementIds: ['366-E2'],
        criterionIds: ['366-E2-PC2'],
        explanation:
            "Clarify or confirm the need by paraphrasing before you resolve.",
      ),
      QuizQuestion(
        question:
            "Which set best describes clear agent messages in service communication?",
        options: [
          "Long, vague, and jumbled",
          "Clear, concise, and coherent",
          "Fast, loud, and incomplete",
        ],
        correctIndex: 1,
        elementIds: ['365-E1'],
        criterionIds: ['365-E1-PC2'],
        explanation:
            "Clarity, conciseness, and coherence make messages easy to understand and act on.",
      ),
      QuizQuestion(
        question:
            "A request must be finished by another department. Best solution delivery action?",
        options: [
          "Promise a result you cannot complete",
          "Direct the customer to the correct support path and explain what happens next",
          "End the call without explanation",
        ],
        correctIndex: 1,
        elementIds: ['366-E3'],
        criterionIds: ['366-E3-PC3'],
        explanation:
            "Accurate direction to the correct support path is part of providing information and directions.",
      ),
      QuizQuestion(
        question:
            "An upset customer keeps raising their voice. Strong difficult-conversation approach?",
        options: [
          "Match their anger and talk over them",
          "Listen fully, confirm what you heard, share accurate next steps constructively",
          "Hang up without acknowledgment",
        ],
        correctIndex: 1,
        elementIds: ['367-E2'],
        criterionIds: ['367-E2-PC1'],
        explanation:
            "Diffuse tension with active listening, facts, and constructive next steps.",
      ),
      QuizQuestion(
        question:
            "Before a full close, which check best confirms customer satisfaction?",
        options: [
          "Does that resolve the issue for you, or is there anything else you need help with?",
          "I am done now.",
          "Call back if something happens, maybe.",
        ],
        correctIndex: 0,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "Confirm resolution or further help before the professional sign-off.",
      ),
      QuizQuestion(
        question:
            "In the full call flow, the Opening Spiel comes before which steps?",
        options: [
          "Only before the Closing Spiel",
          "Before identify the need, resolve, confirm satisfaction, and close",
          "After confirm satisfaction",
        ],
        correctIndex: 1,
        elementIds: ['366-E1'],
        criterionIds: ['366-E1-PC1'],
        explanation:
            "Opening is step 1. Then identify the need, resolve, confirm satisfaction, and close.",
      ),
      QuizQuestion(
        question:
            "A customer gives three instructions in one sentence: cancel the add-on, keep the main plan, and send the confirmation by email. What should you do?",
        options: [
          "Do the first instruction and forget the rest",
          "Read the three instructions back in order, confirm them, then do each one",
          "Ask the customer to call again later",
        ],
        correctIndex: 1,
        elementIds: ['366-E3'],
        criterionIds: ['366-E3-PC2'],
        explanation:
            "Carrying out written and verbal instructions accurately starts with reading them back in order and confirming them.",
      ),
      QuizQuestion(
        question:
            "A customer asks for two things in one call: the current balance and the due date. What is the best response?",
        options: [
          "Answer the balance and move on",
          "Answer both points in order, then ask if anything else is needed",
          "Tell the customer to check the app instead",
        ],
        correctIndex: 1,
        elementIds: ['365-E2'],
        criterionIds: ['365-E2-PC1'],
        explanation:
            "Listening means answering each request the customer made, in order, before you close.",
      ),
      QuizQuestion(
        question:
            "An older customer on a landline says the line is not clear. How should you adjust your reply?",
        options: [
          "Speak faster so the call ends sooner",
          "Use short plain words, slow down, and check that they heard you",
          "Use the same words and pace as before",
        ],
        correctIndex: 1,
        elementIds: ['365-E2'],
        criterionIds: ['365-E2-PC2'],
        explanation:
            "Awareness of the audience and purpose means matching your words, pace, and checks to the caller.",
      ),
      QuizQuestion(
        question:
            "A customer says the delivery is three days late. Which empathy line fits the purpose of the call?",
        options: [
          "I know how you feel. My order was late too.",
          "I understand the delay is frustrating. Let me check where your order is now.",
          "You need to calm down first.",
        ],
        correctIndex: 1,
        elementIds: ['367-E1'],
        criterionIds: ['367-E1-PC2'],
        explanation:
            "Empathy fits the call when it names the customer's feeling and leads to a useful next step. It is not about your own story.",
      ),
    ],
  ),
  Assessment(
    id: "gf_typing_1",
    type: AssessmentType.typing,
    title: "Grand Final Typing - Opening",
    instructions: "Type the professional opening line exactly.",
    typingTargetText:
        "Thank you for calling. This is Alex. How may I help you today?",
  ),
  Assessment(
    id: "gf_typing_2",
    type: AssessmentType.typing,
    title: "Grand Final Typing - Empathy",
    instructions: "Type the empathy line exactly.",
    typingTargetText: "I understand how frustrating that must be.",
  ),
  Assessment(
    id: "gf_voice_1",
    type: AssessmentType.voice,
    title: "Grand Final Voice - Opening",
    instructions: "Practice this opening line clearly.",
    voiceTargetScript:
        "Thank you for calling. This is Alex. How may I help you today?",
  ),
  Assessment(
    id: "gf_voice_2",
    type: AssessmentType.voice,
    title: "Grand Final Voice - Closing",
    instructions: "Practice this closing line clearly.",
    voiceTargetScript:
        "Is there anything else I can help you with today? Thank you for calling.",
  ),
];
