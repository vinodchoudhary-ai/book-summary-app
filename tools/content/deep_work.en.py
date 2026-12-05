import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=Deep+Work+Cal+Newport",
"intro": "Deep Work by Cal Newport, a computer science professor, argues that the ability to focus without distraction on hard tasks is becoming rare and, at the same time, more valuable. Most of us spend our days answering messages, attending meetings and switching between apps. This kind of shallow work keeps us busy but rarely produces our best results. Newport calls focused, uninterrupted effort deep work, and he says people who can do it will thrive in a world full of distraction. This summary explains the book's main ideas in simple words: why deep work matters, why it is so hard, and the practical rules Newport suggests for building a focused life. The examples come from Indian students, office workers, freelancers and business owners, because the challenge of the constantly buzzing phone is the same everywhere.",
"ideas": [
{"title": "Deep work is rare and valuable",
 "body": [
  "Newport defines deep work as professional activity done in a state of distraction-free concentration that pushes your mental abilities to their limit. Writing a strong report, solving a hard coding problem, studying for a competitive exam or designing a new product all need this kind of focus. Shallow work, in contrast, is easy, often done while distracted, and easy for others to copy: replying to emails, scrolling updates, attending routine calls.",
  "He argues that two groups do especially well in today's economy: people who can quickly learn hard things, and people who can produce at a very high level of quality and speed. Both depend on deep work. You cannot master a new skill or produce excellent work while checking your phone every five minutes.",
  "At the same time, deep work is becoming rare. Open offices, group chats, notifications and social media pull our attention in many directions. Many people go through a full working day without a single hour of true concentration. That rarity is exactly what makes the skill valuable. If few people can do it, those who can stand out.",
  "Think of two students preparing for the same entrance exam. One studies for eight hours with the phone nearby and checks messages constantly. The other studies for four hours with the phone in another room. The second student often learns more, because those four hours are truly focused.",
  "Newport gives a simple formula to explain this: high-quality work produced equals time spent multiplied by intensity of focus. If your intensity is low because you keep switching tasks, even long hours give poor results. If your intensity is high, you can produce more in less time, and still have energy left for the rest of your life."
 ],
 "takeaway": "Focused, distraction-free work produces the most valuable results, and because few people can do it, it is a real advantage.",
 "action": "Track one workday honestly. Count how many minutes you spent in truly focused work without checking your phone."},
{"title": "Shallow work feels productive but is not",
 "body": [
  "Newport explains why so many workplaces drift into shallow work. Answering messages quickly makes people look busy and responsive. In many offices, being visibly busy is treated as a sign of productivity, even when little valuable work gets done. He calls this using busyness as a proxy for productivity.",
  "There is also the principle of least resistance. Without clear measures of what matters, people do whatever is easiest in the moment. It is easier to reply to a group chat than to start a difficult proposal, so the proposal waits while the chat continues.",
  "Constant connection has a hidden cost. Every time you switch from a task to a message and back, part of your attention stays stuck on the previous activity. Newport describes this as attention residue. Even a quick glance at your phone can lower the quality of your thinking for some time afterwards.",
  "The lesson is not that shallow work is useless. Some of it is necessary. But it should be kept in its place, limited and scheduled, so that it does not quietly fill the whole day."
 ],
 "takeaway": "Being busy is not the same as being productive. Every quick switch to messages leaves attention residue that weakens your best thinking.",
 "action": "Pick two fixed times today to check messages. Keep notifications off outside those times and note how your work feels."},
{"title": "A deep life is a good life",
 "body": [
  "Newport also makes a personal case for deep work. He argues that a life built around focused effort is not only more productive but also more satisfying. Psychology research shows that people often feel happiest when they are absorbed in a challenging activity that stretches their skills, a state sometimes called flow.",
  "Craftspeople understand this well. A carpenter shaping a piece of wood, a musician practising a raga or a cook preparing a complex dish all experience deep satisfaction from focused work. Newport suggests that knowledge work can offer the same meaning, if we give it our full attention.",
  "Our attention also shapes how we experience life. If your attention is constantly pulled towards complaints, news and random updates, your days feel scattered and stressful. If it is directed towards meaningful work and important relationships, life feels richer, even if your circumstances are the same.",
  "So deep work is not just a career strategy. It is a way to spend more of your waking hours on things that matter to you, instead of letting your attention be harvested by apps designed to keep you scrolling."
 ],
 "takeaway": "Focused effort on meaningful work tends to bring more satisfaction than a scattered day of shallow tasks.",
 "action": "Recall the last time you were fully absorbed in a task. Write down what you were doing and plan more time for it this week."},
{"title": "Choose a deep work routine that fits your life",
 "body": [
  "Newport describes several ways to fit deep work into your schedule. Some people use a monastic approach, cutting out almost all shallow obligations to focus on one big goal. Writers or researchers who disappear for months to finish a major project follow this style.",
  "Others use a bimodal approach, dividing their time into clear blocks: a few days or weeks of intense focus, followed by periods of normal, connected work. A teacher might use vacations for deep research and term time for teaching and meetings.",
  "The rhythmic approach is the most practical for many people. You set a regular time every day for deep work, such as 6 to 8 in the morning, and protect it like an important appointment. Over time, this rhythm becomes a habit that needs less willpower.",
  "Finally, the journalistic approach means fitting deep work into whatever free time appears, switching into focus mode quickly. This is harder and works best for people who already have strong focus skills. Most beginners do better with a fixed daily rhythm.",
  "Whichever approach you choose, start small. If you are used to constant interruptions, even thirty minutes of real focus can feel hard at first. Increase the length slowly, the way you would build up any exercise, until long stretches of concentration feel normal."
 ],
 "takeaway": "Pick a deep work style that fits your life. For most people, a fixed daily time block is the easiest to sustain.",
 "action": "Block a fixed 60 to 90 minute slot in your calendar every day this week for deep work, and treat it like a meeting."},
{"title": "Build rituals that make focus easier",
 "body": [
  "Great thinkers often rely on rituals to get into deep work. Newport suggests deciding in advance where you will work, how long, and what rules you will follow. For example: in the study room, from 7 to 9 AM, phone in another room, no internet except for one research website.",
  "Rituals reduce the need for willpower. If you have to decide each day when and how to focus, you will often find a reason to delay. If the decision is already made, you just follow the routine. Small cues like making a cup of tea, putting on headphones or clearing your desk can signal your brain that deep work is starting.",
  "Newport also describes making a grand gesture to support deep work. Some people check into a hotel or go to a quiet library to finish an important project. The change of place and the cost involved raise the importance of the task in your mind and increase commitment.",
  "Working with others can help too, if done carefully. Short, focused discussions with a colleague can spark ideas. But the actual deep work, like writing or solving the problem, is usually best done alone."
 ],
 "takeaway": "Decide in advance where, when and how you will focus. Rituals and small cues remove the daily struggle to begin.",
 "action": "Write a short deep work ritual: place, start time, duration, phone rule and one cue that marks the start. Use it tomorrow."},
{"title": "Embrace boredom to train your focus",
 "body": [
  "Newport argues that focus is like a muscle. If you constantly reach for your phone at the first moment of boredom, while waiting in a queue, during an advertisement or at a red light, you train your brain to crave distraction. Then, when you sit down to do hard work, your mind cannot stay still.",
  "He suggests a simple practice: schedule your internet use rather than scheduling your offline time. Decide in advance when you will use the internet, and stay offline outside those blocks, even when you are bored. At first, this feels uncomfortable. Over time, your tolerance for boredom grows, and so does your ability to focus.",
  "Another exercise is productive meditation. During a walk, a commute or a simple chore, think about one specific problem from your work. When your mind wanders, gently bring it back. This trains you to hold your attention on a single topic without external help.",
  "Many students in India already know the value of this. Those who study without constant phone breaks often find they can concentrate for longer during exams. The ability to sit with a hard problem without escaping is a learned skill."
 ],
 "takeaway": "Reaching for your phone at every moment of boredom weakens your focus. Practise staying with boredom to build attention.",
 "action": "Next time you wait in a queue or travel, keep your phone in your pocket and think through one problem instead."},
{"title": "Quit or limit social media on purpose",
 "body": [
  "Newport does not say all technology is bad. He asks us to choose tools carefully, like a craftsman choosing tools for a workshop. A tool deserves a place in your life only if its benefits clearly outweigh its costs for the goals that matter most to you.",
  "Many people use social media because it offers some benefit, such as staying in touch or getting news. But they rarely weigh that benefit against the hours of attention it takes. Newport suggests identifying your main professional and personal goals, then asking whether each platform truly helps you reach them.",
  "He proposes an experiment: stop using a social media app for thirty days without announcing it. At the end, ask two questions. Would the last thirty days have been noticeably better with the app? Did anyone care that I was not using it? For many people, the honest answer to both is no.",
  "He also warns about using the internet for entertainment in the evening. Endless scrolling fills free time but leaves you tired and unsatisfied. Planning your leisure, such as reading, a hobby or meeting friends, makes rest more refreshing and leaves you better prepared for deep work the next day."
 ],
 "takeaway": "Keep a digital tool only if its benefits clearly outweigh its costs for your important goals. Many apps fail that test.",
 "action": "Pick one social media app and stop using it for 30 days without telling anyone. Review honestly at the end."},
{"title": "Drain the shallows",
 "body": [
  "The final rule is to reduce shallow work as much as possible. Newport suggests scheduling every minute of your workday in blocks. This is not about being rigid. It is about making conscious decisions about where your time goes, instead of letting the day happen to you. If plans change, you simply update the schedule.",
  "He also suggests asking how long it would take to train a smart graduate with no special knowledge to do a task. If the answer is a few weeks, the task is probably shallow. If it would take months or years, it is deep. This simple test shows which tasks truly use your skills.",
  "Once you know which tasks are shallow, you can ask your manager or clients how much of your week should go to them. Many managers, when asked directly, prefer that their best people spend more time on deep, valuable work.",
  "Another tool is a shutdown ritual at the end of the workday. Review unfinished tasks, plan the next day, then say a phrase like 'shutdown complete' and stop thinking about work. This gives your mind real rest and makes the next day's focus stronger.",
  "Newport also suggests making yourself a little harder to reach. Clear expectations about response times, fewer meetings and more thoughtful emails reduce the constant back-and-forth that eats up the day."
 ],
 "takeaway": "Plan your day in blocks, limit shallow tasks and end work with a clear shutdown ritual so your mind can recover.",
 "action": "Tonight, write tomorrow's schedule in blocks, including one deep work block, and end your day with a shutdown ritual."},
{"title": "Rest is part of deep work",
 "body": [
  "It may seem strange in a book about focus, but Newport insists that real downtime is essential. Our capacity for deep work each day is limited. Research he cites suggests that even experts can manage only about four hours of truly intense concentration a day. Beyond that, quality drops sharply.",
  "This means working late into the night rarely produces more deep work. It usually produces more shallow work, done tired and distracted. Newport recommends a clear end to the workday, after which you do not check email or think about tasks. The evening is for family, hobbies, exercise and sleep.",
  "Downtime also helps your brain solve problems. Some research suggests that the unconscious mind keeps working on complex decisions while you rest. Many people notice that solutions arrive during a walk, a bath or after a good night's sleep, not while staring at the screen.",
  "Finally, rest recharges your attention. Time in nature, quiet walks or simply sitting without a screen restore the mental energy that focused work uses up. Skipping rest is like running a phone on low battery all day. It keeps working, but not well.",
  "For people in demanding jobs in Indian cities, where long hours are often seen as a sign of commitment, this can feel uncomfortable. But Newport's point is practical: if you protect your evenings, your mornings become far more productive."
 ],
 "takeaway": "Deep work capacity is limited to a few hours a day. Real rest in the evening recharges attention and even helps solve problems.",
 "action": "Pick a fixed time to stop work tonight. After it, no work email or chats until the next morning."},
{"title": "Make yourself harder to reach",
 "body": [
  "Email and chat apps have made us available to everyone all the time. Newport suggests that this constant availability is a hidden tax on deep work. Every message invites a quick reply, and every quick reply breaks concentration.",
  "One approach is to set clear expectations. Let people know that you check messages at certain times of day and will reply within a reasonable window, not instantly. Most people adjust quickly, and genuine emergencies can still reach you by phone.",
  "Newport also suggests writing better messages. Instead of sending a vague question that starts a long back-and-forth, write a complete message that proposes a solution. For example, instead of 'When can we meet?', write 'Let us meet on Tuesday at 3 PM or Wednesday at 11 AM. Reply with one, and I will send the invite.' This saves several rounds of chat.",
  "He even recommends not replying to some messages at all, when they are vague, unimportant or would take too much effort for little value. This feels rude at first, but often nothing bad happens. Your time and attention are limited, and protecting them is part of doing your job well."
 ],
 "takeaway": "Constant availability eats away at focus. Set response expectations, write complete messages and let unimportant ones go.",
 "action": "Rewrite your next work message so it fully solves the question in one go, with clear options and a next step."},
{"title": "Measure the work that matters",
 "body": [
  "Newport borrows an idea from business execution: focus on the wildly important, act on lead measures, keep a visible scoreboard and create a rhythm of accountability. Applied to deep work, this means choosing a small number of important goals and tracking the hours of deep work you put into them.",
  "Lead measures are activities you control that drive results, such as hours of focused study or pages written. Lag measures are the results themselves, like exam scores or a published book. Lag measures come too late to change your behaviour. Lead measures give you feedback every day.",
  "A simple scoreboard can be powerful. Mark each hour of deep work on a calendar or chart. Seeing the marks add up builds motivation, and a blank week tells you something is wrong while there is still time to fix it.",
  "Weekly reviews complete the system. Look at the scoreboard, celebrate progress, notice what blocked you and plan the next week. This rhythm turns deep work from a good intention into a reliable habit."
 ],
 "takeaway": "Track hours of deep work on your most important goals. Measuring the input you control keeps you on course.",
 "action": "Make a simple chart and mark every hour of deep work you do this week. Review it on Sunday."}
],
"closing": "Deep Work argues that focused, uninterrupted effort is one of the most valuable skills in a distracted world, and also a path to a more satisfying life. Choose a routine that fits your life, build rituals, train your attention by tolerating boredom, be selective about digital tools, reduce shallow work and track the hours that matter. You do not need to quit the modern world, only to take back control of your attention. If these ideas helped you, the full book offers many more stories and practical techniques. It is well worth reading in full.",
"quiz": [
 {"q": "What is 'attention residue'?", "options": ["Dust on a desk", "Part of your attention staying stuck on a previous task after switching", "A type of meditation", "Notes left after a meeting"], "answer": 1},
 {"q": "Which approach sets a fixed daily time for deep work?", "options": ["Monastic", "Bimodal", "Rhythmic", "Journalistic"], "answer": 2},
 {"q": "What is the purpose of a shutdown ritual?", "options": ["To restart the computer", "To end work clearly so the mind can rest and recover", "To check all social media", "To start a new project"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
