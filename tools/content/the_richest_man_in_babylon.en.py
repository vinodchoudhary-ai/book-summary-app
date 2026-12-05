import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=The+Richest+Man+in+Babylon+George+Clason",
"intro": "The Richest Man in Babylon by George S. Clason was first published nearly a hundred years ago as a set of short pamphlets given out by banks and insurance companies. It teaches basic money lessons through simple stories set in ancient Babylon, a rich city of traders, craftsmen and moneylenders. The main character, Arkad, started life as a humble scribe and became the wealthiest man in the city by following a few clear rules. Because the lessons are told as stories rather than theory, they are easy to remember and still feel practical today. This summary explains the key ideas in simple words and connects them to modern Indian life, from monthly salaries and SIPs to loans, gold and get-rich-quick schemes. It is general education about money habits, not personal financial advice.",
"ideas": [
{"title": "A part of all you earn is yours to keep",
 "body": [
  "The book begins with two friends, a chariot builder and a musician, who work hard all their lives but remain poor. They wonder why their old classmate Arkad became rich while they did not. When they ask him, Arkad shares the first and most important lesson: a part of all you earn is yours to keep.",
  "Most people pay everyone else first. They pay the landlord, the grocer, the phone company and the shopkeeper, and keep whatever is left, which is often nothing. Arkad's lesson is to pay yourself first. Before spending on anything else, set aside at least one tenth of your income for your future.",
  "For a salaried person in India, this can be as simple as an automatic SIP or a recurring deposit that starts on salary day. If you earn 40,000 rupees a month, putting aside 4,000 before you spend anything else builds a habit of saving that grows quietly in the background.",
  "Arkad explains that you will hardly miss this tenth. People usually adjust their spending to whatever money they have in hand. If ninety percent is what you see, ninety percent is what you learn to live on. But the tenth you keep becomes the seed of your future wealth.",
  "The key word is all. A part of every income, including bonuses, gifts and side earnings, should be saved. Small, steady savings from every source add up faster than occasional large efforts.",
  "Arkad admits that he did not understand this lesson at first. When a moneylender named Algamish first taught it to him, Arkad saved for a year and then lost the money in a poor investment. He had to start again. What made him rich was not one clever move but the habit of keeping a part of every earning, year after year, even after mistakes."
 ],
 "takeaway": "Pay yourself first. Save at least one tenth of every income before spending on anything else.",
 "action": "Set up an automatic transfer of at least 10 percent of your income to savings or an SIP on the day you get paid."},
{"title": "Control your spending",
 "body": [
  "Arkad's second lesson is to control your expenses. He notices that people's spending always rises to match their income. When they get a raise, they find new things to buy, and they end up just as short of money as before. He calls these wants that disguise themselves as needs.",
  "In modern India, this shows up as lifestyle creep. A bigger salary brings a bigger flat, a newer phone, more eating out and more expensive holidays. Each one seems reasonable on its own. Together, they swallow the extra income, leaving no room to save.",
  "Arkad advises making a budget. Write down what you truly need and what you merely want. Pay for your necessities, choose some wants that really matter to you, and drop the rest. A budget is not about being miserly. It is about deciding where your money goes instead of letting it slip away.",
  "He also reminds us that our desires are endless, but our income is limited. No amount of money can satisfy every wish. Choosing carefully what we spend on is the only way to have both a good life today and security for tomorrow.",
  "A useful test is to wait before any non-essential purchase. If you still want it after a week, and it fits your budget, buy it with a clear conscience. Many impulsive wants disappear with a little time.",
  "Festivals and weddings deserve special mention in an Indian context. Social pressure can push families to spend far beyond their means, sometimes with loans. Arkad's advice would be to plan these expenses in advance, save for them separately and decide on a limit that does not damage the family's future."
 ],
 "takeaway": "Spending naturally grows to match income. A simple budget separates real needs from passing wants and protects your savings.",
 "action": "List last month's expenses in two columns: needs and wants. Choose one want to cut this month."},
{"title": "Make your money work for you",
 "body": [
  "Saving is the first step, but Arkad says money that just sits idle will not make you rich. Your savings should be put to work so they earn more money, and those earnings should also be put to work. He describes each coin as a worker that brings back more coins, its children, and even their children.",
  "This is the power of compounding. Money invested in a sensible way earns returns, and those returns earn further returns over time. A small amount invested regularly for many years can grow into a large sum.",
  "In Babylon, Arkad lent money to trustworthy traders and craftsmen who paid interest. Today, the tools are different: mutual funds, index funds, public provident fund, fixed deposits and other investments. The principle is the same: keep your savings productive.",
  "Arkad stresses that you should never spend the earnings of your money while it is still growing. Reinvest them. Spending the returns too early is like eating the seeds instead of planting them.",
  "He also says that wealth grows slowly at first and then faster. Patience is essential. People who expect quick results often give up or take foolish risks.",
  "Arkad compares wealth to a tree. It grows from a tiny seed, and the sooner the seed is planted, the sooner the tree gives shade. Every month you wait is a month of growth lost. A small seed planted today is worth more than a big one planted in ten years."
 ],
 "takeaway": "Put your savings to work so they earn more, and reinvest the earnings. Over time, compounding multiplies your money.",
 "action": "Look at where your savings sit today. If much of it is idle in a low-interest account, learn about one long-term option this week."},
{"title": "Guard your treasure from loss",
 "body": [
  "Arkad's fourth lesson is to protect your savings from loss. He tells the story of how he once gave his savings to a brick-maker who promised to buy precious jewels abroad. The brick-maker knew nothing about jewels and was cheated. Arkad lost everything. The lesson stayed with him: never trust your money to people who do not understand the business.",
  "The first rule of investing, he says, is security of the principal. A high return is useless if you lose the money itself. Before investing, ask whether you can get your money back and whether the person or company has a proven record in that field.",
  "This is very relevant in India, where people sometimes lose savings to chit fund scams, fake investment schemes, unregulated apps or tips from strangers on social media promising guaranteed high returns. If something sounds too good to be true, it usually is.",
  "Arkad advises seeking the advice of wise people who handle money professionally and have done so successfully. Today, that might mean registered advisers, regulated products and well-known institutions, rather than a cousin's friend with a hot tip.",
  "Small, safe returns that compound for years beat large promised returns that end in losses. Protecting your capital is what keeps your money working for you.",
  "Arkad adds a gentle warning about lending to friends and relatives. Kindness is good, but lending money you cannot afford to lose, to people who cannot repay, can damage both your savings and the relationship. If you want to help, consider giving a smaller amount as a gift rather than a loan you will worry about."
 ],
 "takeaway": "Protect your principal first. Avoid schemes promising high returns and invest only through people and products with a proven, regulated record.",
 "action": "Check that every investment you hold is with a regulated entity. Write down how you would get your money back from each."},
{"title": "Make your home a profitable investment",
 "body": [
  "Arkad's fifth rule is to own your own home. In Babylon, people who rented paid high amounts to landlords and had little security. Those who owned their homes enjoyed lower living costs over time, more stability for their families and a sense of pride.",
  "Arkad notes that a man's family feels more secure in a home of their own. Children grow up with stability, and the family is not at the mercy of a landlord raising the rent or asking them to leave.",
  "In modern India, buying a home is a big decision with many factors: city prices, interest rates, job mobility and family needs. The book's simple rule does not cover all of these. But its spirit is still useful: over the long term, aim to reduce your housing cost and gain security, rather than spending heavily on housing that leaves you with nothing.",
  "Importantly, Arkad's advice is to own a home you can afford, not the biggest house possible. A home loan with an EMI that eats up most of your income defeats the purpose and adds risk.",
  "Whether you rent or buy, the goal is the same: housing that gives security without blocking your ability to save and invest."
 ],
 "takeaway": "Aim for housing that gives your family security and lower long-term costs, without an EMI that stops you saving.",
 "action": "Calculate what share of your monthly income goes on rent or EMI. If it is over a third, think about how to reduce it over time."},
{"title": "Prepare for old age and your family's future",
 "body": [
  "Arkad's sixth rule is to ensure a future income. Every person will grow old, and every person will one day leave their family behind. A wise person prepares for both, so that he does not depend on others in old age and his family is not left in hardship.",
  "In Babylon, people buried treasure or made long-term arrangements. Today, we have retirement savings, pension schemes, the public provident fund, the national pension system, health insurance and term life insurance.",
  "Many Indian families traditionally depended on children for support in old age. That can still happen, but relying on it alone is risky. Living longer, rising medical costs and changing family structures make personal retirement savings important.",
  "Term life insurance is a simple way to protect dependants if the earning member dies early. Health insurance protects savings from being wiped out by a hospital bill. These are not investments for returns. They are shields for your family.",
  "Starting early makes this much easier. Small, regular contributions from your twenties can build a large retirement fund, thanks to compounding. Waiting until your fifties makes the task much harder."
 ],
 "takeaway": "Plan early for retirement income and protect your family with insurance, so neither old age nor sudden loss becomes a crisis.",
 "action": "Check whether you have health insurance and, if anyone depends on your income, term life insurance. Fill any gap this month."},
{"title": "Increase your ability to earn",
 "body": [
  "Arkad's seventh rule is to increase your ability to earn. The more skilled and knowledgeable you become, the more you can earn. He encourages people to keep learning, improve their craft and become more valuable to others.",
  "He also says that desire must be strong and definite. A vague wish to be rich is weak. A clear goal, such as saving a specific amount in a specific time, gives direction. As you achieve small goals, you build the confidence and skill to reach larger ones.",
  "For an Indian professional today, this could mean learning new skills online, getting a certification, improving communication, or building a side business. A small investment in your skills can raise your income for decades.",
  "Arkad also values honesty and responsibility. He says a person should pay debts promptly, take care of family, and make a will. Being reliable builds trust, and trust brings more opportunities.",
  "He even suggests that a person who respects himself will seek to improve not only his skill but also his manners and reputation, because people prefer to do business with those they respect.",
  "Saving protects what you earn, but growing your income gives you more to save. The two together build wealth faster than either alone."
 ],
 "takeaway": "Keep learning and improving your skills to raise your earning power, and set clear, specific money goals.",
 "action": "Choose one skill that could raise your income and spend 30 minutes this week learning it."},
{"title": "Good luck follows those who act",
 "body": [
  "In one story, a group of Babylonians discuss how to attract good luck. They realise that luck is not random magic. Opportunities come to everyone, but most people hesitate, delay and let them pass. The lucky ones are those who act promptly when a good opportunity appears.",
  "They tell of a farmer who could have bought a flock of sheep at a good price but delayed, and another person bought it and made a profit. The difference was not luck. It was the willingness to decide and act.",
  "This does not mean jumping into every opportunity without thinking. It means preparing in advance, so that when a good opportunity appears, you have savings available and the knowledge to judge it, and then you act without unnecessary delay.",
  "In investing, procrastination can be costly. Many people plan to start an SIP next month, then next year, and lose years of compounding. Starting with a small amount today is often better than waiting for the perfect moment.",
  "The book says that procrastination is a habit we must fight. Good fortune favours people who are prepared and decisive.",
  "Being prepared also means having some money ready. An opportunity, such as a good business partnership or a sharp market fall in quality investments, is only useful if you have savings to act on it. People who spend everything cannot take advantage of good luck even when it knocks."
 ],
 "takeaway": "Luck often comes down to being prepared and acting promptly when a sound opportunity appears, instead of delaying.",
 "action": "Pick one money task you have been postponing, such as starting an SIP or buying insurance, and complete it this week."},
{"title": "Get out of debt with a clear plan",
 "body": [
  "One story follows Dabasir, a camel trader who fell deeply into debt through careless living and was sold into slavery. After escaping, he decides to face his creditors honestly and repay every debt. He realises that a man in debt cannot hold his head high.",
  "His plan is simple. From his earnings, he saves one tenth for himself, uses seven tenths to live on, and pays two tenths to his creditors, sharing the payment fairly among them. He visits each creditor, explains his plan and asks for patience.",
  "Slowly, Dabasir pays everyone back. Some creditors are rude at first, but most appreciate his honesty. In the end, he is free of debt and has savings of his own, a complete change from where he started.",
  "This plan works well today for anyone with credit card debt, personal loans or borrowed money from relatives. Keep living within seventy percent, save ten percent so you build a habit, and use twenty percent to steadily repay debt, starting with the most expensive.",
  "The most important step is the decision to take responsibility. Debt grows when ignored. It shrinks when faced with a clear plan and steady action."
 ],
 "takeaway": "Face debt honestly with a plan: live on 70 percent, save 10 percent and use 20 percent to steadily repay what you owe.",
 "action": "List every debt you have with its interest rate. Plan to repay the most expensive one first using a fixed part of your income."},
{"title": "Hard work is a friend, not an enemy",
 "body": [
  "The final story is about Sharru Nada, a wealthy merchant who was once a slave. A fellow slave taught him that hard work was the way to freedom. He learned to work harder and better than others, earning trust and eventually buying his freedom.",
  "The book argues that hard work is not a punishment. It is the path to respect, skill and opportunity. People who see work as an enemy try to do as little as possible. People who see it as a friend put in their best effort, and over time, their effort is rewarded.",
  "This message can feel old-fashioned, but it holds up. In any career or business, people who take responsibility, finish tasks well and go a little beyond what is asked tend to grow faster.",
  "Hard work does not mean overwork or ignoring health. It means taking pride in doing your job well and seeing effort as an investment in yourself.",
  "Combined with saving, wise investing and avoiding debt, hard work completes the picture. It increases what comes in, while the other rules protect and grow it."
 ],
 "takeaway": "See work as a friend that builds skill, trust and opportunity. Steady, good effort combines with wise money habits to create wealth.",
 "action": "Pick one task at work this week and do it noticeably better than required. Notice how people respond."}
],
"closing": "The Richest Man in Babylon teaches timeless money rules through simple stories. Save at least a tenth of all you earn, control your spending, make your money work for you, protect it from loss, secure your home and your future, increase your ability to earn, act on good opportunities, repay debts with a plan, and treat hard work as a friend. None of these ideas is complicated, but following them steadily for years can transform your finances. This summary is general education, not personal advice. If these ideas helped you, the original stories are short, charming and easy to read. It is well worth reading in full.",
"quiz": [
 {"q": "What is Arkad's first rule of wealth?", "options": ["Borrow to invest", "A part of all you earn is yours to keep", "Spend first, save later", "Buy gold only"], "answer": 1},
 {"q": "What did Arkad learn from losing money through the brick-maker?", "options": ["Always seek the highest return", "Never trust money to people who do not understand the business", "Jewels are always safe", "Savings should stay idle"], "answer": 1},
 {"q": "In Dabasir's debt plan, what share of earnings goes to repaying creditors?", "options": ["One tenth", "Two tenths", "Half", "All of it"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
