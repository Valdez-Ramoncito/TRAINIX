class LessonDialogue {
  final String customerLine;
  final List<String> replies;
  final int bestIndex;
  final String feedback;

  const LessonDialogue({
    required this.customerLine,
    required this.replies,
    required this.bestIndex,
    required this.feedback,
  });
}

const Map<String, LessonDialogue> lessonDialogues = {
  'os_1': LessonDialogue(
    customerLine: 'Hello? Is anyone there?',
    replies: [
      'Yes?',
      'Thank you for calling Northline Support. This is Ana. How may I help you today?',
      'Please state your concern.',
    ],
    bestIndex: 1,
    feedback:
        'A full opening thanks the caller, names the company and you, and offers help. A short "Yes?" gives no trust.',
  ),
  'os_2': LessonDialogue(
    customerLine: 'Hi, is this the billing line?',
    replies: [
      'Hold on.',
      'Yes. May I have your account number?',
      'Thank you for calling Northline Billing. This is Ana. How may I help you today?',
    ],
    bestIndex: 2,
    feedback:
        'Thanks, company, your name, then an offer of help. The formula stays the same on every call.',
  ),
  'os_3': LessonDialogue(
    customerLine: 'Sorry, I did not catch your name.',
    replies: [
      'It is on the recording.',
      'Of course. This is Ana, from Northline Support. How may I help you today?',
      'Ana. Next question?',
    ],
    bestIndex: 1,
    feedback:
        'Say your name slowly and warmly, then invite the concern again. Never make the customer feel slow.',
  ),
  'os_4': LessonDialogue(
    customerLine: 'I have been waiting for ten minutes.',
    replies: [
      'That is not my fault.',
      'I am sorry for the wait. Thank you for calling Northline. This is Ana. How may I help you?',
      'Everyone is busy today.',
    ],
    bestIndex: 1,
    feedback:
        'A short apology, then the standard opening. No excuses and no blame.',
  ),
  'psp_1': LessonDialogue(
    customerLine: 'Sorry, you are speaking too fast.',
    replies: [
      'I will say it again the same way.',
      'Of course. I will slow down. Let me start again.',
      'I cannot slow down. We have a queue.',
    ],
    bestIndex: 1,
    feedback: 'Pace is part of clarity. Slow down and start the sentence again.',
  ),
  'psp_2': LessonDialogue(
    customerLine: 'Can you repeat that email address?',
    replies: [
      'It is the same as before.',
      'Certainly. I will say it slowly, in parts: ana dot reyes, at northline dot com.',
      'Just check your inbox.',
    ],
    bestIndex: 1,
    feedback:
        'Break long details into small parts and say each part slowly.',
  ),
  'ti_1': LessonDialogue(
    customerLine: 'My card was charged twice.',
    replies: [
      'Okay. What is your number.',
      'I understand. Let me check that for you right away.',
      'Calm down.',
    ],
    bestIndex: 1,
    feedback:
        'A warm, steady tone shows that you take the issue seriously. Flat words sound careless.',
  ),
  'ti_2': LessonDialogue(
    customerLine: 'This is the third time I called, and nobody helps me!',
    replies: [
      'I will speak louder so you hear me.',
      'I can hear how frustrating this is. I will help you fix it.',
      'Please lower your voice.',
    ],
    bestIndex: 1,
    feedback:
        'Lower your volume and slow down. A calm tone helps the customer calm down.',
  ),
  'al_1': LessonDialogue(
    customerLine: 'The app closes every time I upload a photo.',
    replies: [
      'So the app closes when you try to upload a photo. Is that right?',
      'Many apps do that.',
      'Did you restart it?',
    ],
    bestIndex: 0,
    feedback:
        'Say back what you heard and check it. That is active listening.',
  ),
  'al_2': LessonDialogue(
    customerLine:
        'I was charged on Friday, the refund is missing, and the app is slow.',
    replies: [
      'Please repeat all of it.',
      'Let me make sure I have this. You were charged on Friday and the refund is missing. Correct?',
      'One problem at a time.',
    ],
    bestIndex: 1,
    feedback:
        'Paraphrase the main points and confirm them. This catches errors early.',
  ),
  'al_3': LessonDialogue(
    customerLine: 'I already told the last agent this.',
    replies: [
      'I did not get that note.',
      'I am sorry you had to repeat it. I have your details now. Please tell me the part that is still wrong.',
      'Then call back later.',
    ],
    bestIndex: 1,
    feedback:
        'Do not blame the last agent. Acknowledge the repeat, then move forward.',
  ),
  'cc_1': LessonDialogue(
    customerLine: 'is my acct on hold??',
    replies: [
      'ur acct is on hold due to non-pymt',
      'Your account is on hold because the last payment did not go through. I can help you fix that now.',
      'Account issue. Wait.',
    ],
    bestIndex: 1,
    feedback:
        'Use full words, give one clear reason, and offer one next step.',
  ),
  'cc_2': LessonDialogue(
    customerLine: 'how do i reset my pin?',
    replies: [
      'Reset it.',
      'Open Settings, tap Security, then tap Reset PIN. I will stay here until it works.',
      'Read the guide.',
    ],
    bestIndex: 1,
    feedback: 'Give the steps in order, then offer to stay until it works.',
  ),
  'cc_3': LessonDialogue(
    customerLine: 'So do I get a refund?',
    replies: [
      'It should be fine soon.',
      'Yes. The refund goes back to your card in 3 to 5 business days.',
      'Possibly.',
    ],
    bestIndex: 1,
    feedback: 'Use a clear yes or no first, then the exact detail.',
  ),
  'ps_1': LessonDialogue(
    customerLine: 'I cannot log in.',
    replies: [
      'You cannot log in? That is a problem.',
      'I can help you get back in. Let us reset your password together.',
      'The system is down for everyone.',
    ],
    bestIndex: 1,
    feedback: 'Say what you can do, not what is blocked.',
  ),
  'ps_2': LessonDialogue(
    customerLine: 'Can I get it today?',
    replies: [
      'No, that is impossible.',
      'Today is not possible. The earliest is tomorrow at 9 a.m. I can book that for you.',
      'We do not do same day.',
    ],
    bestIndex: 1,
    feedback: 'Say what is possible, then the next best option.',
  ),
  'ps_3': LessonDialogue(
    customerLine: 'This is the third time I called about this.',
    replies: [
      'You need to be patient.',
      'I am sorry you had to call again. I will stay on this until we find the answer.',
      'That is not our fault.',
    ],
    bestIndex: 1,
    feedback:
        'Own the moment, avoid blame, and promise your attention.',
  ),
  'em_1': LessonDialogue(
    customerLine: 'I lost my job and now I cannot pay this bill.',
    replies: [
      'Payment is still due.',
      'I am sorry. That sounds like a hard time. Let me see what options we have.',
      'That is not our concern.',
    ],
    bestIndex: 1,
    feedback: 'Name the feeling, then look for options with the customer.',
  ),
  'em_2': LessonDialogue(
    customerLine: 'I have been on hold for 40 minutes.',
    replies: [
      'Everyone is on hold today.',
      'I am sorry for the long wait. Thank you for staying. I will help you now.',
      'You can call back later.',
    ],
    bestIndex: 1,
    feedback: 'Apologise for the wait and thank the customer for staying.',
  ),
  'em_3': LessonDialogue(
    customerLine: 'Can you promise the refund today?',
    replies: [
      'Yes, I promise.',
      'I understand you need it today. I cannot promise the bank time. I can send the request now and give you the reference.',
      'No.',
    ],
    bestIndex: 1,
    feedback:
        'Show care, state the limit, and offer what you can do.',
  ),
  'em_4': LessonDialogue(
    customerLine: 'This is useless! Nothing works!',
    replies: [
      'Do not shout at me.',
      'I can hear you are upset. I want to fix this. May I confirm your account so I can start?',
      'I will end this call.',
    ],
    bestIndex: 1,
    feedback:
        'Acknowledge the feeling, state your intent, then ask one calm question.',
  ),
  'fw_1': LessonDialogue(
    customerLine: 'Is my order shipped?',
    replies: [
      'Um, like, I think, uh, maybe yes?',
      'Let me check. Yes, it shipped this morning.',
      'Uh, hold on, um, wait.',
    ],
    bestIndex: 1,
    feedback: 'A short pause is better than a filler. Check, then answer.',
  ),
  'fw_2': LessonDialogue(
    customerLine: 'I will wait while you check.',
    replies: [
      'Um, uh, so, yeah, let me see.',
      'One moment while I check your order. Thank you for waiting. It ships today.',
      'Then wait in silence.',
    ],
    bestIndex: 1,
    feedback: 'Use a clear hold line, then return with the answer.',
  ),
  'pi_1': LessonDialogue(
    customerLine: 'My internet is broken.',
    replies: [
      'Restart your router.',
      'I can help. Is the light on the router red, and did this start today?',
      'Buy a new router.',
    ],
    bestIndex: 1,
    feedback: 'Ask one short question to get the facts first.',
  ),
  'pi_2': LessonDialogue(
    customerLine: 'The app is slow.',
    replies: [
      'Clear your cache.',
      'When is it slow: opening, login, or payments? When did it last work well?',
      'Many users say that.',
    ],
    bestIndex: 1,
    feedback: 'Narrow down where and when the problem happens.',
  ),
  'pi_3': LessonDialogue(
    customerLine: 'Just fix it, I do not care how.',
    replies: [
      'Okay, I will change your plan.',
      'Before I change anything, let me confirm. You want the 5 GB plan, not the 10 GB plan. Correct?',
      'Done.',
    ],
    bestIndex: 1,
    feedback: 'Confirm the need before you act. This prevents rework.',
  ),
  'pc_1': LessonDialogue(
    customerLine: 'Sorry, what was that word?',
    replies: [
      'Never mind.',
      'Let me say it clearly: verification. It means I check your identity first.',
      'Everyone knows that word.',
    ],
    bestIndex: 1,
    feedback: 'Repeat the word slowly and explain it in plain language.',
  ),
  'pc_2': LessonDialogue(
    customerLine: 'I did not understand the last part.',
    replies: [
      'The card is active, effective immediately, subject to confirmation.',
      'Of course. The short version: your card is now active. You can use it today.',
      'Listen again.',
    ],
    bestIndex: 1,
    feedback: 'Give the short version, one idea at a time.',
  ),
  'sd_1': LessonDialogue(
    customerLine: 'So what will you do?',
    replies: [
      'We will look into it.',
      'I will reset your login today. You will get an email in 10 minutes. Then you can sign in with the same password.',
      'Someone will contact you.',
    ],
    bestIndex: 1,
    feedback:
        'Say what you will do, when, and what the customer does next.',
  ),
  'sd_2': LessonDialogue(
    customerLine: 'Why does the app need my location?',
    replies: [
      'It is in the policy.',
      'The app uses location to show the nearest store. You can turn it off in Settings and the app still works.',
      'Turn it on or it breaks.',
    ],
    bestIndex: 1,
    feedback: 'Give the reason, then the choice, in plain words.',
  ),
  'sd_3': LessonDialogue(
    customerLine: 'Okay, thanks. That is all.',
    replies: [
      'Bye.',
      'Before we finish, can you try to sign in now so we know it works?',
      'It should work.',
    ],
    bestIndex: 1,
    feedback: 'Confirm the fix with the customer before you close.',
  ),
  'cs_1': LessonDialogue(
    customerLine: 'That is all I needed.',
    replies: [
      'Okay.',
      'Thank you for calling Northline. Your case number is 4471. Is there anything else I can help with? Have a good day.',
      'Goodbye.',
    ],
    bestIndex: 1,
    feedback:
        'Recap, case number, offer more help, then a warm close.',
  ),
  'cs_2': LessonDialogue(
    customerLine: 'So I am all set?',
    replies: [
      'Yes.',
      'Yes. Your address is updated, and a confirmation email is on the way. Is there anything else I can help with?',
      'Check your email.',
    ],
    bestIndex: 1,
    feedback:
        'Confirm what was done, what comes next, then offer more help.',
  ),
  'cs_3': LessonDialogue(
    customerLine: 'Wait, I have one more question.',
    replies: [
      'I already closed the ticket.',
      'Of course. I am still here. What is your question?',
      'Call back tomorrow.',
    ],
    bestIndex: 1,
    feedback:
        'Do not rush the close. Ask if there is anything else first.',
  ),
  'sk_1': LessonDialogue(
    customerLine: 'Is this a bank?',
    replies: [
      'Sort of.',
      'We are a payment service, not a bank. Your money is held with our partner bank.',
      'Read our website.',
    ],
    bestIndex: 1,
    feedback:
        'State what your business is and is not, in one clear line.',
  ),
  'sk_2': LessonDialogue(
    customerLine: 'Why is there a pending charge on my card?',
    replies: [
      'It is stuck.',
      'A pending charge is an authorisation. It usually clears in 3 to 5 business days. If it stays after that, we can dispute it.',
      'Ask your bank.',
    ],
    bestIndex: 1,
    feedback: 'Explain the term, the normal time, and the next step.',
  ),
  'sk_3': LessonDialogue(
    customerLine: 'My phone will not connect to Wi-Fi.',
    replies: [
      'Buy a new phone.',
      'Let us check in order. Is Wi-Fi on, do you see the network name, and does another device connect?',
      'It is broken.',
    ],
    bestIndex: 1,
    feedback: 'Check the simple things first, in a fixed order.',
  ),
  'sk_4': LessonDialogue(
    customerLine: 'Can you tell me my test result?',
    replies: [
      'Yes, it is normal.',
      'I can share results only after I verify your identity. May I have your date of birth and member number?',
      'Ask your doctor.',
    ],
    bestIndex: 1,
    feedback: 'Verify identity before you share any health information.',
  ),
  'sk_5': LessonDialogue(
    customerLine: 'Why is my data so slow?',
    replies: [
      'You used it all.',
      'You have used 95 percent of your data, so speed is reduced until your cycle resets on the 28th. I can add a top-up now.',
      'Buy a new plan.',
    ],
    bestIndex: 1,
    feedback: 'Give the cause, the reset date, and the choice.',
  ),
  'sk_6': LessonDialogue(
    customerLine: 'Can you approve my loan today?',
    replies: [
      'Yes, sure.',
      'I cannot approve loans. I can send your file to the loan team and give you the reference. They reply within one business day.',
      'No.',
    ],
    bestIndex: 1,
    feedback:
        'State your limit, then the handover and the time.',
  ),
};

LessonDialogue? dialogueForLesson(String lessonId) {
  return lessonDialogues[lessonId];
}
