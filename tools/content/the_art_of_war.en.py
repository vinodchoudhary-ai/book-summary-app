import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=The+Art+of+War+Sun+Tzu",
"intro": "The Art of War is a short book on military strategy written in ancient China, traditionally credited to a general named Sun Tzu, about two and a half thousand years ago. It is made of thirteen brief chapters covering planning, deception, terrain, timing and leadership. Although it was written for generals, its ideas have been applied for centuries to business, sports, politics, negotiation and personal life. Its central message is surprising for a book about war: the best victory is the one won without fighting, through preparation, understanding and smart positioning. This summary explains the book's main ideas in simple language and connects them to modern situations such as business competition in India, office challenges and personal goals. The aim is not to encourage conflict, but to show how clear thinking can help you avoid unnecessary battles and win the ones that matter.",
"ideas": [
{"title": "Win without fighting",
 "body": [
  "Sun Tzu writes that the highest skill is to defeat the enemy without fighting at all. Winning a hundred battles is not the peak of excellence. Defeating the opponent's plans before conflict begins is far better, because battles are costly even for the winner.",
  "This idea applies strongly to business. Price wars, for example, often damage all competitors. A company that wins customers through a better product, smarter positioning or a strong partnership can grow without bleeding money in a direct fight.",
  "In daily life, many arguments at work or in the family cost more than they gain. Winning an argument may leave relationships damaged. Sun Tzu's approach suggests finding ways to reach your goal while avoiding needless conflict, such as preparing well, understanding the other side and offering solutions that work for both.",
  "This does not mean avoiding all competition or never standing firm. It means choosing conflict only when it is necessary and when there is no better path. Every battle uses resources that could be used elsewhere.",
  "Sun Tzu also warns that long conflicts drain a nation. No country has ever benefited from a long war. In the same way, long legal disputes, extended rivalries and endless office politics drain energy and money."
 ],
 "takeaway": "The best victory avoids costly conflict. Reach your goals through preparation and positioning rather than direct battles.",
 "action": "Think of one ongoing conflict in your life or work. Write down a way to reach your goal without a direct fight."},
{"title": "Know yourself and know your opponent",
 "body": [
  "One of the most quoted lines in the book says, in essence: if you know your enemy and know yourself, you need not fear the result of a hundred battles. If you know yourself but not the enemy, for every victory you will suffer a defeat. If you know neither, you will lose every battle.",
  "Knowing yourself means understanding your strengths, weaknesses, resources and limits honestly. Many people and companies overestimate their abilities and enter battles they cannot win.",
  "Knowing your opponent means studying their strengths, weaknesses, plans and habits. In business, this could mean understanding competitors' pricing, customer base, finances and likely responses.",
  "For a job seeker, knowing yourself means being clear about your skills and gaps. Knowing the opponent might mean understanding what the employer needs and what other candidates offer. Preparation based on this knowledge greatly increases the chances of success.",
  "Sun Tzu stresses that this knowledge must come from real information, not guesses or superstition. He even devotes a chapter to the use of spies, showing how much he valued accurate intelligence."
 ],
 "takeaway": "Success depends on honest knowledge of yourself and accurate knowledge of your opponent or situation.",
 "action": "Write down your three biggest strengths and weaknesses for a current goal, then do the same for your main competitor or obstacle."},
{"title": "Plan carefully before acting",
 "body": [
  "The book begins with planning. Sun Tzu says that the general who makes many calculations before battle wins, while the one who makes few loses. Victory is often decided before the battle begins.",
  "He lists factors to assess before war, including moral strength, weather, terrain, leadership and discipline. By comparing these factors honestly with the opponent's, a general can predict which side is likely to win.",
  "In modern terms, planning means analysing the market, your resources, your team and the competition before launching a new product, starting a business or making a big investment. Many failures come from rushing in without proper analysis.",
  "Planning is not about making rigid rules. It is about understanding the situation well enough to make good decisions and adapt when things change.",
  "A simple habit inspired by Sun Tzu is to list the key factors for success before any big decision and rate yourself honestly on each. If you are weak in many, it may be better to wait or change your approach. Sun Tzu also says that the plan should be shared clearly with those who carry it out. A brilliant plan that only the leader understands is weak, because the people doing the work cannot adapt it sensibly when things change."
 ],
 "takeaway": "Victory is often decided by planning before action. Assess key factors honestly before committing to any battle.",
 "action": "Before your next big decision, list five factors that will decide success and rate yourself from 1 to 5 on each."},
{"title": "All warfare is based on deception",
 "body": [
  "Sun Tzu writes that all warfare is based on deception. When able to attack, appear unable. When near, appear far. Hold out baits to entice the enemy. This idea is about not revealing your plans and strengths to opponents who could use them against you.",
  "In business, this might mean keeping new product plans confidential until launch, or not revealing your negotiation limits too early. Competitors who know your plans can respond before you act.",
  "It is important to understand this idea ethically. Sun Tzu was writing about war between enemies. In business and personal life, lying to customers, partners or colleagues damages trust and reputation, which are valuable long-term assets. Keeping strategy private is wise; being dishonest is not.",
  "A more useful modern reading is about surprise and unpredictability. If competitors can easily predict your moves, they can prepare. Being thoughtful about what you share, and when, can give you an advantage.",
  "The idea also works defensively. Expect that others may not reveal everything. In negotiations or deals, verify claims rather than accepting them at face value. A buyer who checks references, a lender who reads the fine print and an investor who reads the annual report are all applying this lesson in a modern, honest way."
 ],
 "takeaway": "Keep your plans and strengths private from opponents and verify others' claims, but never confuse strategy with dishonesty.",
 "action": "Before your next negotiation, decide what information you will keep private and what you will verify from the other side."},
{"title": "Attack weakness, avoid strength",
 "body": [
  "Sun Tzu compares an army to water. Water flows away from high places and towards low ones. In the same way, an army should avoid the enemy's strong points and strike at weak points.",
  "In business, this means not attacking a market leader where it is strongest. Instead, find areas the leader ignores or serves poorly. A small company might focus on a customer segment, region or product feature that bigger players neglect.",
  "Many successful Indian businesses grew by serving smaller towns or price-sensitive customers that large companies overlooked. By the time the large players noticed, the smaller firms had built strong positions.",
  "This principle also applies to personal development. Instead of competing in crowded fields where you are weak, find areas where your unique combination of skills gives you an advantage.",
  "Sun Tzu also says that what is of supreme importance in war is to attack the enemy's strategy. Sometimes the best move is to make the opponent's plan ineffective, rather than fighting their forces directly."
 ],
 "takeaway": "Like water, flow around strength and towards weakness. Compete where opponents are weak or absent.",
 "action": "Identify one area your competitors serve poorly. Write down how you could serve it better."},
{"title": "Use momentum and timing",
 "body": [
  "Sun Tzu speaks of energy and momentum. He compares a well-timed attack to a hawk swooping on its prey or a boulder rolling down a mountain. The force comes not only from strength but from timing and position.",
  "Good timing means acting when conditions are favourable and waiting when they are not. A general who attacks at the right moment can achieve great results with less effort.",
  "In business, launching a product when market demand is rising, entering a market when competitors are distracted, or investing when prices are low can create strong momentum. The same action at the wrong time may fail.",
  "Patience is part of timing. Sun Tzu advises waiting for the right moment rather than acting out of impatience or pressure. Many mistakes in investing and business come from acting too early or too late.",
  "Once momentum is gained, it should be used fully. A company that gains early traction should build on it quickly before competitors respond. Momentum also matters for people. A team that wins a small early victory gains confidence and energy for the larger challenges ahead, which is why wise leaders often start with achievable goals."
 ],
 "takeaway": "Strength combined with good timing creates momentum. Wait for favourable conditions, then act decisively.",
 "action": "For one goal, ask: is now the right time, or should I prepare more and wait for a better moment?"},
{"title": "Adapt to changing conditions",
 "body": [
  "Sun Tzu says that just as water has no constant form, there are no constant conditions in war. A good general adapts tactics to the situation, rather than following fixed rules.",
  "This flexibility is vital in today's fast-changing world. Technology, customer preferences and competition change quickly. Businesses that stick rigidly to old methods often fall behind.",
  "Many Indian businesses adapted rapidly during the pandemic. Restaurants moved to delivery, shops started taking orders on messaging apps and teachers moved classes online. Those who adapted survived and sometimes grew.",
  "Adaptation does not mean abandoning your goals. It means changing methods to reach those goals as conditions change. A fixed destination with flexible routes is the idea.",
  "Sun Tzu also stresses the value of understanding terrain, meaning the environment in which you operate. Different terrains require different approaches. A strategy that works in one market may fail in another."
 ],
 "takeaway": "Conditions always change. Keep your goals steady but adapt your methods to the situation and the terrain.",
 "action": "Think of one method you have used for years. Ask whether conditions have changed enough to try a different approach."},
{"title": "Leadership and discipline",
 "body": [
  "Sun Tzu describes the qualities of a good general: wisdom, sincerity, kindness, courage and strictness. A general must care for his soldiers, but also maintain discipline.",
  "He says that if a general treats soldiers like his own children, they will follow him anywhere. But if he is kind without being firm, they will become spoiled and useless. Balance is essential. Fairness in rewards and punishments keeps trust high.",
  "In modern workplaces, good leaders support their teams, communicate clearly and lead by example, while also setting standards and holding people accountable.",
  "Sun Tzu also warns of dangerous faults in leaders: recklessness, cowardice, a hasty temper, an excessive concern for honour and too much worry about soldiers' comfort. Each can be exploited by an opponent.",
  "Clear communication matters too. Sun Tzu notes that if orders are unclear, it is the commander's fault. Leaders must make sure everyone understands the plan and their role."
 ],
 "takeaway": "Good leaders combine care with discipline, communicate clearly and avoid emotional faults that opponents can exploit.",
 "action": "Ask one team member whether your instructions are always clear. Use their answer to improve how you communicate."},
{"title": "Speed matters, but long campaigns ruin",
 "body": [
  "Sun Tzu warns that while we have heard of foolish haste in war, cleverness has never been seen associated with long delays. Long campaigns exhaust money, supplies and the morale of soldiers. The longer a war goes on, the more likely it is that neighbours will take advantage of the weakness.",
  "He discusses the economics of war in detail: the cost of chariots, armour, food and transport over long distances. Every extra day in the field drains the treasury. Prices rise, people grow poor and the state weakens even if battles are won.",
  "In business, this is similar to projects that drag on for months beyond schedule, or start-ups that burn cash for years without finding customers. Each month of delay costs money and energy and gives competitors time to catch up.",
  "The lesson is to plan for decisive action with clear goals and limits. Set a time and budget for each effort, review progress honestly, and be ready to stop or change course if it is not working, rather than letting it drift.",
  "Sun Tzu also suggests using the opponent's resources where possible, such as capturing supplies instead of transporting your own. In business terms, this might mean partnering with others, using existing platforms or reusing what you already have, rather than building everything from scratch.",
  "For personal goals, the same thinking helps. A study plan or fitness programme with a clear end date and checkpoints is more likely to succeed than an open-ended intention that slowly loses energy."
 ],
 "takeaway": "Long, drawn-out efforts drain resources and morale. Set clear goals, time limits and budgets, and act decisively.",
 "action": "Pick one project that has dragged on. Set a firm deadline and decide in advance what you will do if it is not done by then."},
{"title": "Understand the ground you stand on",
 "body": [
  "Several chapters of The Art of War deal with terrain: open ground, narrow passes, high ground, difficult ground and ground where the army is cut off. Each type calls for different tactics. On some ground you should move quickly; on other ground you should not fight at all.",
  "Sun Tzu also describes situations by their effect on soldiers. On ground where escape is impossible, soldiers fight with full commitment. On ground close to home, they may be tempted to scatter. A wise general understands how the environment affects people's behaviour.",
  "In modern life, terrain can mean the market you operate in, the culture of your organisation or the rules of your industry. A strategy that works in a fast-growing city market may fail in a slow, relationship-driven rural market. A tactic that works in a start-up may fail in a government department.",
  "Understanding terrain means doing your homework before entering a new field. Talk to people who already work there, study how successful players behave and notice the hidden rules that are not written down.",
  "It also means choosing favourable ground where possible. Just as a general prefers high ground, a business or a professional should look for markets, roles and situations where their strengths are most valuable."
 ],
 "takeaway": "Every environment has its own rules. Study the terrain before entering, and choose ground where your strengths count most.",
 "action": "Before entering a new market, job or project, speak to two people who already operate there and ask about its unwritten rules."},
{"title": "Keep your own position secure first",
 "body": [
  "Sun Tzu writes that skilled warriors first make themselves invincible, then wait for the enemy to become vulnerable. Securing yourself against defeat is in your own hands; the opportunity to defeat the enemy is provided by the enemy.",
  "This means focusing first on strengthening your own position: building resources, improving skills and reducing weaknesses. Then, when the opponent makes a mistake, you can take advantage.",
  "In business, this might mean maintaining healthy finances, strong customer relationships and efficient operations. A company with a strong base can survive tough times and seize opportunities when competitors struggle.",
  "In personal finance, it means having an emergency fund, avoiding heavy debt and investing steadily. This security lets you take advantage of opportunities, such as buying good investments during market falls.",
  "This idea reduces anxiety, because you focus on what you can control rather than worrying constantly about opponents. It also brings patience, because a strong position lets you wait calmly for the right opening."
 ],
 "takeaway": "First make yourself hard to defeat, then wait for opportunities. Your security is in your hands; others' mistakes create openings.",
 "action": "List three ways to strengthen your own position this month, such as savings, skills or relationships."},
{"title": "Choose your battles wisely",
 "body": [
  "Sun Tzu advises fighting only when there is something important to gain and a good chance of winning. He warns against acting out of anger, pride or impatience, because emotional decisions often lead to defeat.",
  "He writes that a ruler should not start a war out of anger, and a general should not fight a battle out of resentment. Anger can change back to happiness, but a destroyed kingdom cannot be restored.",
  "This applies well to everyday life. Responding angrily to a rude message, quitting a job in frustration or making a big investment out of fear of missing out are examples of emotional battles that can cause lasting harm.",
  "Choosing battles wisely means asking: is this worth fighting? Can I win? What will it cost? Often, the wisest choice is to let small matters pass and save energy for what truly matters.",
  "Sun Tzu's broader lesson is that strategy is about using limited resources wisely. Every fight should serve a clear purpose. Before any conflict, a wise person asks what victory would actually look like, and whether there is a cheaper way to get there. Often the honest answer is that the fight is not needed at all."
 ],
 "takeaway": "Fight only for important goals with a good chance of success, and never act out of anger or pride.",
 "action": "Next time you feel angry about something, wait 24 hours before responding and ask whether it is worth the fight."}
],
"closing": "The Art of War teaches that the best strategists avoid unnecessary conflict, know themselves and their opponents, plan carefully, attack weakness, use timing and momentum, adapt to changing conditions, lead with care and discipline, secure their own position first and choose their battles wisely. Though written for ancient generals, these ideas remain powerful for business, careers and personal life. If these ideas helped you, the original text is short and can be read in an afternoon, with many translations and commentaries available. It is well worth reading in full.",
"quiz": [
 {"q": "According to Sun Tzu, what is the highest skill in war?", "options": ["Winning every battle", "Defeating the enemy without fighting", "Having the largest army", "Attacking first"], "answer": 1},
 {"q": "What does Sun Tzu compare a flexible army to?", "options": ["A mountain", "Water", "Fire", "A tree"], "answer": 1},
 {"q": "Why does Sun Tzu warn against acting out of anger?", "options": ["Anger is tiring", "Emotional decisions can cause lasting, irreversible harm", "It frightens soldiers", "It is against the law"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
