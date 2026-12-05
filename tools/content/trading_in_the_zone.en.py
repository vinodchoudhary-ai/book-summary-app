import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=Trading+in+the+Zone+Mark+Douglas",
"intro": "Most new traders believe that success comes from finding the perfect strategy: the right indicator, the right chart pattern or the right tip from a WhatsApp group. Trading in the Zone by Mark Douglas makes a very different claim. Douglas spent years coaching traders and noticed that people with good strategies still lost money, while some with simple methods made steady profits. The difference was not knowledge. It was the way they thought about risk, losses and uncertainty. This summary explains the book's main ideas in plain language. You will see why the market feels so stressful, why your mind plays tricks on you after a loss, and how professional traders build a calm, rule-based mindset. Our examples use the Indian market, from Nifty options to small-cap stocks, but the ideas apply to any market and any time frame. This is education about trading psychology, not investment advice.",
"ideas": [
{"title": "The real edge is in your mind, not your method",
 "body": [
  "Douglas starts with an uncomfortable observation. Most traders already know enough about charts and indicators to make money. Yet most of them lose. If knowledge were the problem, more courses and more tips would fix it. They do not. The problem sits in how traders behave when real money is on the line.",
  "Think of a trader in Mumbai who has back-tested a simple moving-average strategy and knows it works over hundreds of trades. On paper he is profitable. In real life he skips a signal because the last two trades lost, then jumps into a random trade because he feels he must win the money back. His results now have nothing to do with his strategy. They reflect his fear and his frustration.",
  "The book argues that the market is not hard because it is complex. It is hard because it gives you unlimited freedom. There is no boss, no fixed timetable and no rule that stops you from doubling your position after a loss. In normal life, society gives us structure. In trading, you must create that structure yourself, and that takes a specific kind of mental discipline.",
  "So the first shift Douglas asks for is humble but powerful. Stop looking outside yourself for the answer. Your strategy is a tool. The person using the tool decides whether it makes money. Working on that person, meaning your beliefs, habits and reactions, is the real job of a trader."
 ],
 "takeaway": "A good strategy is necessary but not enough. Consistent results come from consistent behaviour, and that is a mental skill you must train.",
 "action": "Look at your last ten trades and mark each one: did I follow my plan or not? Count how many losses came from breaking your own rules."},
{"title": "Anything can happen on any single trade",
 "body": [
  "The most important belief in the book is short: anything can happen. On any one trade, the market can do something you did not expect, no matter how strong your analysis looks. A perfect breakout can fail. A company with great results can fall because the whole market turns. Big players with more money and different plans are always on the other side.",
  "Most traders say they accept this, but they do not act like it. They place a trade and quietly expect it to work. When it fails, they feel shocked or cheated, as if the market owed them a win. That emotional pain is a sign that they did not truly believe anything could happen.",
  "There is a simple reason for this. In school and at work we are rewarded for being right. A good answer earns marks and praise, a wrong answer brings shame. So our mind treats a losing trade like a wrong answer in an exam. But a trade is not an exam question with one correct answer. It is a bet on an uncertain future, and even the best bet sometimes loses. Seeing the difference between a bad decision and a bad outcome is one of the most useful skills a trader can learn.",
  "Douglas compares a trading edge to a casino. The casino does not know whether the next spin of the roulette wheel will win or lose. It does not care. It knows that over thousands of spins, the small edge in its favour will produce profit. The casino never gets angry at one losing spin, because one spin means nothing on its own.",
  "When you really believe anything can happen, a loss stops being a personal insult. It becomes one result in a long series. This belief protects you from revenge trading, from moving your stop-loss in hope, and from the false confidence that makes you bet too big after a few wins."
 ],
 "takeaway": "Treat every trade as one random outcome in a long series. No single trade can prove you right or wrong.",
 "action": "Before your next trade, say to yourself: this trade can win or lose, and I am fine with either result. Notice whether you actually feel fine."},
{"title": "Think in probabilities, not predictions",
 "body": [
  "Douglas explains that an edge is simply a higher chance of one thing happening than another. It is not a promise. A setup that works 55 times out of 100 is a good edge, but it still fails 45 times. You do not know which 45. They might come one after another.",
  "Many traders in India learn from social media posts where someone shows only the winning trades. This creates the idea that a good trader predicts correctly most of the time. Professional traders think differently. They know their win rate, their average profit and their average loss, and they focus on executing the edge again and again, not on being right.",
  "Imagine tossing a coin that lands heads 60 percent of the time. You would happily bet on heads all day. But if you lose five times in a row, an untrained mind starts doubting the coin. Maybe tails is due? Maybe I should skip the next toss? The edge only pays if you keep betting on heads with the same size, through the losing streaks as well as the winning ones.",
  "Thinking in probabilities also changes how you feel about each trade. Instead of asking, will this trade make money, you ask, is this a valid signal from my edge? If yes, you take it. The outcome of this particular trade is not your job to control."
 ],
 "takeaway": "Your job is to execute an edge many times, not to predict each trade correctly. Results only show up over a series of trades.",
 "action": "Write down your strategy's win rate and average win and loss from past data. If you do not know them, track your next 20 trades to find out."},
{"title": "Fear makes you see only what you want to see",
 "body": [
  "Douglas spends a lot of time on fear, because fear changes what we notice. When we are afraid of losing, our mind filters information. We see the news that supports our trade and ignore the signs that we are wrong. We see danger in every small dip and close good trades too early.",
  "There are four common fears in trading: the fear of being wrong, the fear of losing money, the fear of missing out and the fear of leaving money on the table. Each one leads to a typical mistake. Fear of being wrong makes you hold losers. Fear of missing out makes you chase stocks that have already run up. Fear of leaving money on the table makes you skip your exit plan.",
  "Picture a trader who buys a bank stock before results. The price falls two percent. A calm mind would check the plan and exit at the stop-loss. A fearful mind starts searching for reasons to stay: the long-term story is good, analysts like it, it will surely bounce. The trader is not analysing any more. He is protecting his ego.",
  "The cure is not to become fearless by force. It is to remove the reason for fear. If you have already accepted the risk before entering, and you truly believe anything can happen, there is nothing left to be afraid of. The market can only hurt you in ways you have not already agreed to."
 ],
 "takeaway": "Fear narrows your vision and leads to classic mistakes. Accepting the risk in advance takes away the fuel for fear.",
 "action": "Next time you feel anxious in a trade, name the fear: being wrong, losing money, missing out or leaving money on the table."},
{"title": "Accept the risk fully before you enter",
 "body": [
  "Most traders define their risk, but few accept it. Defining risk means placing a stop-loss. Accepting risk means being emotionally at peace with losing that amount before the trade begins. Douglas argues that only the second one frees your mind.",
  "Here is a simple test. If your stop-loss gets hit, do you feel calm, or do you feel pain, anger or embarrassment? If it hurts, you did not truly accept the risk. You hoped it would not happen. That hope will push you to move the stop, average down or avoid the next trade.",
  "One practical way to accept risk is to size positions so small that a loss feels like a normal business cost. A shopkeeper in Jaipur does not cry over the rent each month. Rent is part of running the shop. In the same way, small, planned losses are the rent you pay for being in the trading business.",
  "When risk is accepted, something interesting happens. You start seeing the market more clearly. You no longer need the market to behave a certain way, so you can notice what it is actually doing. Douglas calls this a carefree state of mind, not careless, but free from the emotional weight of each trade."
 ],
 "takeaway": "A stop-loss defines risk. Being at peace with that loss before entering is what actually protects your decisions.",
 "action": "For the next week, cut your position size until losing on any trade would feel like a small, boring expense. Notice how your decisions change."},
{"title": "The market does not owe you anything",
 "body": [
  "A big source of pain for traders is the feeling that the market is doing something to them. It hit my stop and then reversed. It moved the moment I sold. It is as if the market is against me. Douglas reminds us that the market does not know you exist. It is simply millions of people buying and selling for their own reasons.",
  "When a trader blames the market, he gives away responsibility. He is now a victim, and victims do not learn. A responsible trader asks a different question: what did I do, and was it in line with my plan? If yes, the loss was just a normal outcome. If no, the lesson is about discipline, not about the market.",
  "This mindset matters a lot in fast markets like Indian index options on expiry day, where prices swing wildly within minutes. Traders who see each swing as personal tend to overtrade and chase. Traders who see the swings as neutral information can stay patient and wait for their setup.",
  "Taking full responsibility can feel heavy at first, but it is actually freeing. If the market is not your enemy, you do not need to fight it. You only need to manage yourself, which is the one thing fully under your control."
 ],
 "takeaway": "The market is neutral. Taking full responsibility for your actions turns every loss into a lesson instead of a grievance.",
 "action": "Remove the words 'the market did this to me' from your trading journal. Write instead what you did and whether it matched your plan."},
{"title": "Your beliefs drive your trading behaviour",
 "body": [
  "A large part of the book explains how beliefs are formed. From childhood, we learn ideas about money, success and being wrong. Many of us grow up believing that mistakes are shameful and that a good student always knows the right answer. Those beliefs follow us into trading and clash with the reality of uncertain outcomes.",
  "For example, a person who believes money is hard to earn and easy to lose may cut every profitable trade too soon. A person who believes they must prove themselves may take huge positions to feel important. The strategy is the same, but the hidden beliefs change how it is used.",
  "Douglas says beliefs are like energy that shapes what we see and do. We cannot simply delete an old belief, but we can make a new, more useful belief stronger by acting on it again and again. Every time you follow your rules calmly, you strengthen the belief that you are a disciplined trader.",
  "This means trading discipline is not only about rules on paper. It is about slowly rewiring how you think. The work is similar to building any habit. It feels unnatural at first, then normal, and eventually automatic."
 ],
 "takeaway": "Old beliefs about money and mistakes silently shape your trades. You build new beliefs by acting on them repeatedly.",
 "action": "Write down three beliefs you hold about money or being wrong. Next to each, write a belief that would serve a trader better."},
{"title": "Consistency comes from a simple, repeated process",
 "body": [
  "Douglas suggests an exercise that sounds boring but teaches a lot. Pick one simple setup with a clear entry, a clear stop-loss and a clear exit. Then take the next twenty trades from that setup exactly as written, with the same position size, no matter what. The goal is not to make money in those twenty trades. The goal is to prove to yourself that you can follow a process.",
  "Most traders find this surprisingly hard. After three losses they want to change the rules. After three wins they want to increase size. The exercise exposes the gap between what you plan and what you do. Closing that gap is where consistency begins.",
  "Think of a cricket batter in the nets. The coach asks for the same shot hundreds of times. It is not exciting, but it builds a reliable movement that holds up under pressure in a real match. Trading works the same way. Under pressure, you fall back on what you have practised, so you must practise the right process.",
  "Once you can follow the process for twenty trades, you finally get honest data. You can see whether the edge works, and you can improve it with facts instead of feelings."
 ],
 "takeaway": "Execute one simple edge the same way over a fixed number of trades. Consistent behaviour produces honest data and steady growth.",
 "action": "Choose one setup and commit to the next 20 trades exactly as defined, with a fixed size. Track rule-breaks separately from losses."},
{"title": "Wins can be more dangerous than losses",
 "body": [
  "It sounds strange, but Douglas warns that a run of wins can hurt a trader more than a run of losses. After several wins, a trader feels powerful. He starts believing he can read the market, increases position size and stops checking his rules. Euphoria is just fear's opposite, and it blinds you in the same way.",
  "Many retail traders saw this during strong bull phases. A few months of rising prices made everyone feel like an expert. People borrowed money, traded bigger and ignored risk. When the market turned, those same traders lost far more than they had gained.",
  "The professional approach is to treat wins with the same calm as losses. A win is also just one outcome in a long series. It does not mean you have become smarter, and it does not mean the next trade will win. Your position size and your rules stay the same.",
  "A useful habit is to review winning trades as carefully as losing ones. Did you win because you followed the plan, or because you got lucky after breaking it? A lucky win from a rule-break is actually a warning sign, because it rewards bad behaviour."
 ],
 "takeaway": "Overconfidence after wins leads to bigger bets and broken rules. Stay as neutral about winning streaks as about losing streaks.",
 "action": "After your next winning trade, check whether you followed every rule. If not, record it as a mistake even though it made money."},
{"title": "Trading in the zone means calm, rule-based action",
 "body": [
  "The title of the book describes a state that top traders reach. In the zone, you act without hesitation, you see opportunities clearly and you feel no stress about the outcome. You take the trade when the setup appears, exit when the rules say so, and move on. It looks almost effortless from the outside.",
  "This state is not magic, and it is not about being emotionless. It is the natural result of the ideas in this summary. When you believe anything can happen, think in probabilities, accept risk in advance and take full responsibility, there is little left to cause inner conflict. Your mind becomes quiet enough to simply execute.",
  "Douglas lists a few core truths that traders in the zone hold: anything can happen; you do not need to know what will happen next to make money; there is a random distribution between wins and losses for any edge; an edge is just a higher probability; and every moment in the market is unique. Reading these daily can help them sink in.",
  "Reaching this state takes time and honest self-work. But even small steps toward it, like smaller position sizes, a written plan and a trading journal, reduce stress and improve results long before you become a master."
 ],
 "takeaway": "The zone is what trading feels like when your beliefs match the reality of uncertainty. It is built step by step, not switched on.",
 "action": "Write the five core truths on a card and read them before each trading session for the next month."}
],
"closing": "Trading in the Zone teaches that the biggest battle in trading happens inside your own head. Strategies matter, but they only work when you use them consistently, and consistency depends on how you think about risk and uncertainty. Accept that anything can happen, think in probabilities, accept your risk before every trade, take full responsibility, and treat wins and losses with the same calm. Practise one simple process until it becomes natural. Remember that trading carries real risk, and no book or app can guarantee profits. If these ideas helped you, the full book goes much deeper, with detailed exercises and explanations. It is well worth reading in full.",
"quiz": [
 {"q": "According to the summary, why do many traders with good strategies still lose money?", "options": ["Their strategies are secretly bad", "Their behaviour under pressure breaks their own rules", "Brokers charge too much", "They do not trade often enough"], "answer": 1},
 {"q": "What does it mean to truly accept risk?", "options": ["Never using a stop-loss", "Being at peace with losing the planned amount before entering", "Only trading when sure of a win", "Doubling size after a loss"], "answer": 1},
 {"q": "Why can a winning streak be dangerous?", "options": ["Wins are taxed more", "It can create overconfidence, bigger bets and broken rules", "The market always reverses after wins", "It makes the strategy stop working"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
