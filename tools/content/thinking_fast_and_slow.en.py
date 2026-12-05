import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=Thinking+Fast+and+Slow+Daniel+Kahneman",
"intro": "Thinking, Fast and Slow by Daniel Kahneman, a psychologist who won the Nobel Prize in economics, explains how our minds really make decisions. We like to believe we are careful and logical, but Kahneman shows that much of our thinking happens automatically, quickly and with predictable errors. These errors affect how we invest, shop, judge people, plan projects and even how we remember our holidays. The book is long and detailed, built on decades of experiments. This summary pulls out its most practical ideas and explains them in simple words, with everyday Indian examples from the stock market, cricket, job interviews and family decisions. The goal is not to make you perfectly rational, which nobody is, but to help you notice when your mind is likely to trick you, so you can slow down when it matters most.",
"ideas": [
{"title": "Two systems run your mind",
 "body": [
  "Kahneman describes two ways of thinking, which he calls System 1 and System 2. System 1 is fast, automatic and effortless. It reads faces, finishes the phrase 'bread and', and tells you that 2 plus 2 is 4 without any effort. System 2 is slow, careful and tiring. It is what you use to calculate 17 times 24, fill in a tax form or compare two insurance policies.",
  "Most of the time, System 1 runs our lives, and it does a good job. It lets an experienced driver handle traffic in Bengaluru while chatting with a passenger. It lets a cricket fielder react to a ball in a fraction of a second. Without it, we would be exhausted by every small decision.",
  "The trouble is that System 1 also jumps to conclusions, and System 2 is lazy. System 2 is supposed to check System 1's answers, but it often simply accepts them because checking takes effort. As a result, quick impressions turn into beliefs and decisions without proper review.",
  "A classic puzzle shows this. A bat and a ball cost 110 rupees in total. The bat costs 100 rupees more than the ball. How much is the ball? Most people quickly say 10 rupees. The correct answer is 5 rupees, because then the bat is 105 and the total is 110. The fast answer feels right, and many people never stop to check it.",
  "System 2 also gets tired. Kahneman describes research showing that after hard mental work, people are more likely to give in to temptation or fall back on easy defaults. This is why big decisions made late at night, at the end of a long working day or when you are hungry are often worse. If a choice really matters, make it when your mind is fresh."
 ],
 "takeaway": "Your fast, automatic mind makes most decisions, and your slow, careful mind often fails to check it. Know when to switch on the slow mode.",
 "action": "Before any decision involving money or a commitment over a year, pause and ask: is this a quick feeling or have I actually checked it?"},
{"title": "What you see is all there is",
 "body": [
  "System 1 builds a story from whatever information is in front of it, and it rarely asks what is missing. Kahneman sums this up with a short phrase: what you see is all there is. We feel confident when the story is simple and consistent, even if it is based on very little information.",
  "Imagine hearing that a new company's founder is smart and hard-working. You may quickly decide it is a great investment, without knowing its debt, its competitors or its cash flow. The story you have feels complete, so you do not notice the gaps.",
  "This is why first impressions in job interviews can be so powerful. A confident candidate who speaks well creates a coherent story of competence. The interviewer may then interpret every later answer in that positive light, while ignoring missing skills that were never tested.",
  "The fix is to deliberately ask: what would I need to know to make a good decision here, and do I actually know it? Making a simple list of missing information can bring System 2 into the picture and reduce overconfidence."
 ],
 "takeaway": "We build confident stories from little information and rarely notice what is missing. Ask what you do not know before deciding.",
 "action": "For your next important decision, write down three things you do not know yet that could change your mind."},
{"title": "Anchors pull your estimates",
 "body": [
  "An anchor is a number you see before making an estimate. Kahneman's experiments show that even random anchors strongly influence our judgements. People who first spin a wheel that lands on a high number give higher estimates for unrelated questions than people whose wheel lands on a low number.",
  "Anchors are everywhere in daily life. A shop shows an MRP of 4,999 rupees crossed out and a sale price of 2,499. The first number makes the second look like a bargain, even if the item is worth much less. In salary talks, the first figure mentioned often shapes the final offer.",
  "Investors are anchored too. Many people judge a stock by the price they paid for it or by its 52-week high. A share that has fallen from 1,000 to 600 rupees may look cheap simply because the old price is stuck in their head, not because the business is actually worth more.",
  "You cannot fully escape anchors, but you can weaken them. Before seeing a price or an offer, decide your own estimate based on facts. In negotiations, consider making the first offer yourself, and when you face an extreme anchor, deliberately think of reasons why it might be wrong.",
  "Anchors even affect experts. In experiments, experienced judges and property valuers were influenced by numbers they knew were irrelevant. Their training did not protect them, because the anchor works through System 1, below conscious awareness. Knowing this is a good reason to rely on written criteria and comparable data rather than a single figure someone mentions."
 ],
 "takeaway": "The first number you see heavily shapes your estimates, even if it is random. Form your own estimate before looking at others.",
 "action": "Before your next big purchase or negotiation, write down what you think the fair value is before you look at any price."},
{"title": "Easy-to-remember feels more likely",
 "body": [
  "Kahneman explains that we often judge how common or likely something is by how easily examples come to mind. This is called the availability heuristic. Things that are vivid, recent or widely reported feel more frequent than they really are.",
  "After news of a plane crash, many people feel flying is dangerous and choose to drive long distances instead, even though road travel is far riskier. A dramatic event is easy to recall, so it feels common. Quiet, everyday risks like road accidents or poor diet seem less threatening because they are not front-page news.",
  "In investing, a friend's story of doubling his money in a hot IPO or a crypto coin is vivid and easy to remember. The many people who lost money stay silent. This makes risky bets seem more likely to pay off than they truly are.",
  "To counter this, look for actual numbers instead of relying on stories. Ask, how often does this really happen? What is the base rate? A few minutes of checking data can correct a strong but misleading impression.",
  "The media also shapes what is available in our minds. Topics that get heavy coverage feel more important and more common, while slow, steady trends that do not make headlines feel smaller. Being aware of this helps you separate what is loud from what is actually likely."
 ],
 "takeaway": "Vivid and recent events feel more common than they are. Check the real numbers instead of trusting what comes to mind first.",
 "action": "Next time a story makes you feel something is very risky or very safe, search for the actual statistics before acting."},
{"title": "Ignore the base rate at your peril",
 "body": [
  "A base rate is how often something happens in general. Kahneman shows that people usually ignore base rates when they have a detailed story about a specific case. We focus on the vivid description and forget the overall odds.",
  "Suppose you meet a quiet, organised young man who loves books. Is he more likely to be a librarian or a software engineer? Most people say librarian, because the description fits the stereotype. But there are far more software engineers than librarians in India, so the base rate strongly suggests engineer, even for someone who loves books.",
  "This error is costly in business and investing. Many people start a restaurant believing theirs will succeed because the food is great and the location is good. But the base rate of restaurants that close within a few years is high. Ignoring that number leads to overconfidence and under-preparation.",
  "Good thinking starts with the base rate and then adjusts for the specific details. Ask first, how do cases like this usually turn out? Then ask, what is truly different about this one? Usually, the adjustment should be smaller than your instinct suggests."
 ],
 "takeaway": "Start with how often things like this usually happen, then adjust carefully for specifics. Stories should not override statistics.",
 "action": "Before starting a new project or investment, look up how similar projects usually turn out and write that number down."},
{"title": "Losses hurt more than gains feel good",
 "body": [
  "One of Kahneman's most famous findings is loss aversion. Losing 1,000 rupees feels roughly twice as bad as winning 1,000 rupees feels good. Because of this, we often make choices to avoid losses even when the odds favour taking a risk.",
  "Loss aversion explains why investors hold falling stocks too long. Selling would turn a paper loss into a real one, and that hurts. So they wait, hoping to get back to the purchase price, even when the money would be better used elsewhere. It also explains why people sell winning stocks too early, to lock in the pleasant feeling of a gain.",
  "It shows up outside money too. Employees resist changes at work because they focus on what they might lose rather than what they might gain. Families keep old, unused items because giving them away feels like a loss, a related idea called the endowment effect.",
  "Knowing about loss aversion helps you ask better questions. Instead of asking, how do I avoid this loss, ask, if I did not already own this, would I buy it today at this price? This simple reframing often leads to clearer decisions."
 ],
 "takeaway": "Losses feel about twice as strong as equal gains, which makes us hold losers and avoid good risks. Reframe decisions to see past the pain.",
 "action": "Look at your worst-performing investment and ask: would I buy this today at this price? Act on the honest answer."},
{"title": "The way a choice is framed changes the choice",
 "body": [
  "Kahneman shows that people make different decisions depending on how the same information is presented. This is called framing. A medical treatment described as having a 90 percent survival rate sounds much better than one with a 10 percent death rate, even though they are identical.",
  "Marketers use framing all the time. Yoghurt labelled 95 percent fat-free sounds healthier than yoghurt with 5 percent fat. A bank may describe a loan by its low monthly EMI rather than its total interest cost, because the EMI frame feels lighter.",
  "Framing also affects how we view risk. When choices are framed as gains, people tend to play safe. When the same choices are framed as losses, people take bigger risks to avoid losing. A trader who frames a position as 'I am down 20,000' may take wild risks to get back to zero.",
  "The defence is to reframe deliberately. When you see an offer or a statistic, flip it around and see if it still feels the same. Look at the total cost, not just the monthly cost. Look at the risk of failure, not just the chance of success."
 ],
 "takeaway": "The same facts framed differently lead to different decisions. Flip the frame to see the choice more clearly.",
 "action": "For your next loan or EMI offer, calculate the total amount you will pay over the full period before deciding."},
{"title": "We are overconfident and plan too optimistically",
 "body": [
  "Kahneman describes the planning fallacy: our tendency to underestimate how long projects will take and how much they will cost, while overestimating the benefits. We picture the best-case scenario and forget about all the delays and problems that usually happen.",
  "Anyone who has renovated a home in India knows this. The contractor promises four weeks, and it takes three months. The budget grows as surprises appear. Government projects, weddings, startups and even writing a report follow the same pattern.",
  "The reason is that we plan from the inside view, focusing on our specific project and its details. Kahneman recommends taking the outside view: look at how long similar projects took for other people. This base rate is usually much less flattering, but far more accurate.",
  "Overconfidence also affects experts. Kahneman's research found that many professional stock pickers did not consistently beat the market, yet they felt very confident in their skill. Confidence is a feeling, not proof of accuracy. Being humble about forecasts is a sign of wisdom, not weakness."
 ],
 "takeaway": "We plan from the best case and feel more confident than we should. Use the track record of similar projects as your guide.",
 "action": "For your next project, ask two people how long similar projects took them. Add that buffer to your own plan."},
{"title": "Regression to the mean fools us",
 "body": [
  "Extreme results are often followed by more ordinary ones, simply because luck plays a part in every performance. Kahneman calls this regression to the mean, and he shows that we often invent false explanations for it.",
  "In cricket, a batter who scores a double century in one match is likely to score less in the next, not because he became lazy, but because a double century involves unusual luck as well as skill. A team that has a terrible season is likely to do somewhat better the next year, even with no changes at all.",
  "Kahneman tells a story about flight instructors who believed that praising a good landing made the next one worse, while criticising a bad landing made the next one better. In reality, extreme landings were naturally followed by average ones. The instructors were seeing regression and mistaking it for the effect of their words.",
  "In investing, a fund that topped the charts last year often performs more ordinarily the next. Chasing last year's best performer is a common way to buy high. Look at long-term track records rather than the most recent extreme result."
 ],
 "takeaway": "Extreme results tend to be followed by more average ones. Do not invent stories for what is often just luck evening out.",
 "action": "Before choosing a mutual fund, check its returns over at least five to seven years, not only last year's ranking."},
{"title": "The experiencing self and the remembering self",
 "body": [
  "Kahneman explains that we have two selves when it comes to happiness. The experiencing self lives each moment as it happens. The remembering self looks back and tells the story. Surprisingly, the remembering self usually makes our decisions, and it does not keep accurate records.",
  "The remembering self cares mostly about two things: the peak moment and the ending. A holiday with nine lovely days and a terrible last day, like a missed flight, may be remembered as bad. A painful medical procedure that ends gently is remembered as less painful than a shorter one that ends sharply.",
  "This affects choices in daily life. We plan holidays for memorable photos rather than relaxed days. We stay in jobs because we remember a few great moments while forgetting months of daily stress. Our memory tells a story that may not match what we actually lived through.",
  "Knowing this, you can design better experiences, such as ending meetings, trips or family gatherings on a high note. You can also ask yourself whether a decision serves the life you actually experience every day, not just the story you will tell later."
 ],
 "takeaway": "We remember peaks and endings, not the whole experience, and those memories drive our choices. Pay attention to everyday experience too.",
 "action": "Plan a pleasant ending for your next family outing or meeting, and notice how people remember it afterwards."},
{"title": "Slow down when the stakes are high",
 "body": [
  "Kahneman does not claim we can switch off our biases. Even he admits that knowing about them does not make him immune. What we can do is recognise situations where errors are likely and costly, and deliberately bring in slower thinking.",
  "Practical tools help. Checklists force System 2 to review important points. Asking a trusted friend to argue the opposite view exposes weak assumptions. A pre-mortem, where a team imagines that a project has failed and lists the reasons why, brings hidden risks into the open before it is too late.",
  "Organisations can also be designed to reduce bias. Structured job interviews, where every candidate answers the same questions and is scored on clear criteria, are more reliable than casual conversations. Simple rules and formulas often beat expert gut feeling in predictable areas.",
  "In personal finance, this might mean waiting 24 hours before any large purchase, writing down why you are buying a stock, or setting up automatic investments so that emotions have less chance to interfere."
 ],
 "takeaway": "You cannot remove biases, but you can catch them with checklists, pre-mortems, outside opinions and simple rules.",
 "action": "Before your next big decision, run a quick pre-mortem: imagine it failed in a year and write down three reasons why."}
],
"closing": "Thinking, Fast and Slow reveals that our minds run mostly on fast, automatic thinking that is usually helpful but sometimes badly wrong. We jump to conclusions from little information, get pulled by anchors, judge by vivid examples, ignore base rates, fear losses more than we value gains, react to framing, plan too optimistically and misread luck as skill. Knowing these patterns will not make you perfect, but it will help you recognise the moments when slowing down really matters. If these ideas helped you, the full book contains many more experiments and insights. It is well worth reading in full.",
"quiz": [
 {"q": "In the bat and ball puzzle (total 110 rupees, bat costs 100 more), what does the ball cost?", "options": ["10 rupees", "5 rupees", "15 rupees", "1 rupee"], "answer": 1},
 {"q": "What does loss aversion mean?", "options": ["People enjoy losses", "Losses feel stronger than equal gains", "People never take risks", "Gains feel stronger than losses"], "answer": 1},
 {"q": "What is the 'outside view' in planning?", "options": ["Asking only experts in your team", "Looking at how long similar projects took others", "Planning only for the best case", "Ignoring past data"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
