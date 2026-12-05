import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=The+Psychology+of+Money+Morgan+Housel",
"intro": "We usually think of money as a maths subject: interest rates, returns, spreadsheets. The Psychology of Money by Morgan Housel argues that doing well with money has less to do with how smart you are and more to do with how you behave. A doctor with a big salary can go broke, while a quiet clerk who saves steadily for decades can retire rich. Housel tells short stories about luck, risk, greed, patience and happiness to show that our money decisions are shaped by our experiences, our emotions and the people around us. This summary walks through the book's most useful ideas in simple language, with examples from Indian life, from fixed deposits and gold to SIPs and wedding budgets. It is meant to help you think about money more clearly. It is general education, not personal financial advice.",
"ideas": [
{"title": "Nobody is crazy: we all learn money from our own lives",
 "body": [
  "Housel begins with a kind and useful idea. People make money decisions that look strange to others, but they usually make sense to the person making them. Each of us has seen only a tiny part of how money works, through our family, our country and the years we grew up in. That small slice shapes how we think.",
  "Someone whose parents lived through high inflation and job losses may keep most of their savings in gold and fixed deposits, because those felt safe in their family's experience. Someone who started working during a long stock market rise may think equity always goes up. Neither person is foolish. They are both generalising from what they lived through.",
  "This helps explain why money arguments in families can be so emotional. A father who remembers hard times and a son who has only seen good times are not really arguing about numbers. They are arguing from different life stories. Understanding this makes it easier to listen rather than judge.",
  "It also asks us to be humble about our own views. What feels obvious to you about money may simply reflect when and where you were born. Reading widely, talking to people from different backgrounds and studying history can widen that small slice of experience."
 ],
 "takeaway": "Our money beliefs come from our own limited experiences. Others are rarely crazy, and our own views may be narrower than we think.",
 "action": "Write one money belief you learned from your family. Ask yourself whether it still fits your situation today."},
{"title": "Luck and risk are two sides of the same coin",
 "body": [
  "When someone becomes very rich, we tend to credit their skill. When someone fails, we blame their bad decisions. Housel reminds us that luck and risk play a huge role in both outcomes, and they are hard to see. The same decision can lead to success for one person and disaster for another because of things outside their control.",
  "Think of two friends who both start businesses in 2019 with similar effort and plans. One sells hand sanitiser and protective equipment; the other runs a travel agency. In 2020 one does very well and the other collapses. Their talent did not suddenly change. The world around them did.",
  "This matters because we often copy the habits of successful people without realising how much luck was involved. A famous investor's big win might have been a risky bet that happened to work. Copying that bet could ruin you. Housel suggests looking at broad patterns across many people rather than the story of one hero.",
  "It also means we should be gentle with ourselves and others about failure. A bad outcome does not always mean a bad decision. And a good outcome does not always mean a good one. Focus on decisions you can defend, and leave room for the parts you cannot control."
 ],
 "takeaway": "Success and failure are both shaped by luck and risk we cannot see. Learn from broad patterns, not from single heroes or villains.",
 "action": "Think of one financial success you are proud of. Write down which parts were skill and which parts were luck."},
{"title": "Know when you have enough",
 "body": [
  "One of the most powerful ideas in the book is the idea of enough. Housel tells stories of wealthy, talented people who lost everything because they wanted more than they needed. They took risks with money they already had, to gain money they did not need, and ended up losing the money they did need.",
  "The problem is that the goal post keeps moving. When your income rises, your wants rise too. A bigger flat, a better car, a more expensive school, a fancier wedding. If your expectations always grow faster than your income, you will never feel satisfied, no matter how much you earn.",
  "Social comparison makes this worse. There will always be someone with a larger house in your society or a bigger bonus in your office. Comparing yourself upward is a game with no finish line. Housel suggests that knowing what is enough for you is the only way to stop playing it.",
  "Some things are never worth risking for more money: your reputation, your freedom, your family, your health and your peace of mind. Defining enough is not about giving up ambition. It is about protecting what truly matters from the endless hunger for a little more."
 ],
 "takeaway": "Without a sense of enough, rising wants eat up rising income. Never risk what you need for something you merely want.",
 "action": "Write down what 'enough' looks like for you in five years: home, savings, income. Keep it somewhere you will see it."},
{"title": "Compounding rewards time more than talent",
 "body": [
  "Housel points out a surprising fact about famous investors: much of their wealth was made late in life, simply because they kept investing for a very long time. Their skill mattered, but time mattered even more. Compounding, where returns earn returns, needs years to show its full power.",
  "A simple Indian example makes this clear. Suppose two friends invest the same monthly SIP amount at the same return. One starts at age 25 and stops at 35. The other starts at 35 and continues until 60. Because the first friend's money had extra years to grow, it can end up close to or even larger than the second friend's, despite far fewer years of contributions.",
  "Our minds are not built to understand compounding. We think in straight lines, so we underestimate how fast small amounts grow over long periods. That is why people often chase high returns for a short time instead of decent returns for a long time. The second path is usually far more powerful.",
  "The key lesson is that staying invested matters more than finding the best investment. A good return you can stick with for thirty years beats a great return you abandon after three.",
  "This also means patience is a real financial skill. During the boring middle years, when the portfolio seems to grow slowly and friends boast about quick gains, the temptation to switch strategies is strong. Those boring years are exactly when compounding is quietly doing its work."
 ],
 "takeaway": "Compounding needs time above everything else. A decent return held for decades usually beats a brilliant return held briefly.",
 "action": "Use any online SIP calculator to compare starting today with starting five years later. Notice the difference time makes."},
{"title": "Getting wealthy and staying wealthy are different skills",
 "body": [
  "Getting money requires taking risks, being optimistic and putting yourself out there. Keeping money requires the opposite: humility, caution and a healthy fear that what you have could be taken away. Housel argues that many people master the first skill and fail at the second.",
  "The most important part of staying wealthy is survival. You must avoid any single mistake that can wipe you out: borrowing too much, putting all savings in one stock, or taking a risk that you cannot recover from. If you survive, compounding has time to work. If you are wiped out, it stops.",
  "This is why Housel likes to plan for things going wrong. He keeps more savings than seems needed and avoids debt that could force him to sell at a bad time. He describes himself as optimistic about the long term but paranoid about the short term. Both attitudes can live together.",
  "In India, many families learned this the hard way when a single business loan, a guarantee signed for a relative, or a concentrated bet on one property went wrong. Diversification and an emergency fund may look boring, but they are what keep you in the game."
 ],
 "takeaway": "Making money needs risk-taking; keeping it needs caution. Above all, avoid mistakes that can knock you out completely.",
 "action": "Check whether you have at least six months of expenses in an easy-to-access emergency fund. If not, start building it this month."},
{"title": "Tails drive everything",
 "body": [
  "Housel explains that a small number of events, decisions or investments often produce most of the results. In business, a few products earn most of the profit. In investing, a handful of stocks produce most of the long-term gains of an index. In a career, a few key choices shape your whole path.",
  "This means you can be wrong a lot and still do very well. An investor who buys a broad index fund owns many companies that will disappoint, and a few that will grow enormously. Those few carry the whole portfolio. Being right half the time can be enough if the wins are big and the losses are limited.",
  "It also means that how you behave in a few critical moments matters more than how you behave on ordinary days. Staying calm during a market crash, when most people panic and sell, can matter more than all your other investing decisions combined.",
  "So do not be discouraged by many small failures. Keep trying things where the downside is limited and the upside could be large. And prepare yourself mentally for those rare big moments, because they decide most outcomes."
 ],
 "takeaway": "A few rare events drive most results. You can be wrong often and still succeed if you limit losses and stay in the game for the big wins.",
 "action": "Write down how you will behave if the market falls 30 percent. Decide now, so you are not deciding in panic."},
{"title": "Freedom is the highest dividend money pays",
 "body": [
  "Housel argues that the greatest value of money is not things. It is control over your own time. Being able to wake up and say, I can do what I want today, with whom I want, for as long as I want, is a kind of happiness that no luxury item provides.",
  "Many people earn far more than their grandparents did, but they do not feel freer. They have bigger EMIs, longer commutes and less control over their days. A higher salary that comes with less freedom may not make life better at all.",
  "Savings buy freedom in a very practical way. A person with a year of expenses saved can leave a toxic job, take time to care for a parent, or wait for the right opportunity instead of grabbing the first one. A person with no savings must accept whatever comes. The money in the bank is really a store of choices.",
  "This shifts the purpose of saving. You do not need a specific goal like a car or a house to justify saving. Saving for flexibility, for the unknown and for the ability to say no, is reason enough."
 ],
 "takeaway": "The real dividend of money is control over your time. Savings are stored freedom and options.",
 "action": "Calculate how many months you could live on your savings today. Set a goal to add one more month this year."},
{"title": "Wealth is what you do not see",
 "body": [
  "We judge people's wealth by what they show: cars, phones, clothes, foreign holidays. But Housel points out that this is spending, not wealth. Wealth is the money that was not spent: the savings and investments that sit quietly in an account. By its nature, real wealth is invisible.",
  "Someone driving an expensive car might be rich, or might have a large loan and very little in savings. The car tells you only that they spent money. Meanwhile, a modest neighbour who never upgrades his scooter might have a large investment portfolio you will never see.",
  "This is especially relevant in India, where social pressure to spend on weddings, festivals and appearances can be strong. Spending to impress others often means giving up real wealth to look wealthy. Housel jokes that people who want you to admire their car are really hoping you will admire them, but you rarely do. You imagine yourself in the car instead.",
  "Building wealth requires being comfortable with not showing it. The satisfaction comes from security and freedom, not from others' approval."
 ],
 "takeaway": "Spending is visible; wealth is the money you did not spend. Looking rich and being rich are often opposites.",
 "action": "Before your next big purchase, ask: am I buying this for myself, or to be seen by others? Wait one week if the answer is unclear."},
{"title": "Save without needing a reason",
 "body": [
  "Housel says your savings rate is the part of your finances you control most. You cannot control market returns, and income is only partly in your hands. But how much you spend, and therefore how much you save, depends largely on your habits and expectations.",
  "He suggests saving even without a specific goal. Life is full of surprises: a job loss, a medical bill, a family emergency, or an opportunity that needs cash. Savings without a label protect you from all of these. Waiting to save until you have a clear purpose means you are often unprepared when life surprises you.",
  "Increasing savings often has more to do with lowering your ego than raising your income. If you can be happy with a slightly smaller phone, a simpler celebration or an older car, the difference goes straight into savings. Keeping lifestyle growth slower than income growth is one of the most reliable ways to build wealth.",
  "This also makes you less dependent on high investment returns. A person who saves a lot can reach their goals with ordinary returns. A person who saves little needs extraordinary returns, which tempts them into risky bets."
 ],
 "takeaway": "Your savings rate is the money lever you control most. Save for flexibility, even without a specific goal.",
 "action": "Set up an automatic transfer to savings or an SIP on salary day, so you save before you have a chance to spend."},
{"title": "Always leave room for error",
 "body": [
  "Housel believes that the most important part of any financial plan is planning for the plan not going to plan. He calls this room for error, or a margin of safety. The future is uncertain, and the gap between what you expect and what actually happens can be large.",
  "Room for error can take many forms. It can be extra savings beyond your emergency fund. It can be a lower EMI than the bank is willing to give you. It can be assuming your investments will return less than the brochure suggests. It can be keeping a job you like a little longer before starting a risky business. Each of these gives you a cushion when reality turns out worse than your spreadsheet.",
  "Think of a family that buys a flat with an EMI that uses up most of their monthly income, assuming both salaries will continue and rise. If one person loses a job or a medical emergency hits, the whole plan breaks. A family that chose a slightly smaller flat with a comfortable EMI can absorb the same shock and carry on.",
  "Room for error also helps you stay invested. If you know you will not need to sell during a crash, you can hold calmly while others panic. Housel says the ability to endure is often more valuable than the ability to earn high returns, because endurance lets compounding keep working.",
  "Some people see this caution as being conservative or lacking ambition. Housel sees it as the opposite. A margin of safety is what lets you take sensible risks at all, because you know a bad outcome will hurt but will not destroy you."
 ],
 "takeaway": "Plan for your plan to go wrong. A margin of safety in savings, debt and expectations lets you survive surprises and stay invested.",
 "action": "Check your biggest loan. Could you still pay the EMI for six months if your income fell by a third? If not, build a cushion."},
{"title": "Be reasonable, not perfectly rational",
 "body": [
  "Finance textbooks describe perfectly rational choices. Real people are emotional, and Housel says that is fine. A plan that is a bit less efficient on paper but that you can stick with for decades is better than a perfect plan you abandon at the first scare.",
  "For example, an expert might say that keeping a large cash buffer lowers your returns. But if that cash lets you sleep well and stay invested during a crash, it is worth it. Similarly, paying off a home loan early may not be the best maths, but the peace of mind can be worth more than the extra return.",
  "Housel also admits that he invests in ways that are simple and a little boring, mostly low-cost index funds and cash, because he values staying the course more than squeezing out every last rupee. He knows what helps him behave well.",
  "The point is to know yourself. Choose investments and habits that match your temperament and that you can live with when markets are rough. Consistency beats cleverness over the long run."
 ],
 "takeaway": "A reasonable plan you can follow for decades beats a perfect plan you abandon. Match your money plan to your temperament.",
 "action": "Ask yourself honestly: if my investments fell 40 percent, would I stay invested? If not, adjust your plan now."}
],
"closing": "The Psychology of Money shows that managing money well is less about intelligence and more about behaviour: patience, humility, knowing when you have enough, and avoiding mistakes that can wipe you out. Respect luck and risk, give compounding time, save without needing a reason, value freedom over show, and build a plan you can actually stick with. These ideas are simple, but living them takes steady practice. This summary is general education and not personal financial advice. If these ideas helped you, the full book has many more short, memorable stories. It is well worth reading in full.",
"quiz": [
 {"q": "According to the summary, what matters most for compounding to work?", "options": ["Finding the highest return", "Time, staying invested for many years", "Trading often", "Following famous investors"], "answer": 1},
 {"q": "What does Housel mean by 'wealth is what you do not see'?", "options": ["Rich people hide their money illegally", "Real wealth is the money saved and not spent", "Wealth only exists in gold", "Banks hide your balance"], "answer": 1},
 {"q": "What is described as the highest dividend money pays?", "options": ["Luxury goods", "Social status", "Control over your own time", "A bigger house"], "answer": 2}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
