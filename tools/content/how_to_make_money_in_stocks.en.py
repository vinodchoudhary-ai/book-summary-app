import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=How+to+Make+Money+in+Stocks+William+O%27Neil",
"intro": "How to Make Money in Stocks by William J. O'Neil is one of the best-known books on growth investing. O'Neil, who founded Investor's Business Daily, studied the biggest winning stocks over many decades and looked for what they had in common before their huge price rises. From this research he built a checklist called CAN SLIM, where each letter stands for a trait of future market leaders. He also set strict rules for buying at the right time and, even more importantly, for cutting losses quickly. This summary explains the main ideas in simple words, with examples from the Indian market. It is meant to help you understand the method and its logic. It is general education, not a recommendation to buy or sell any stock, and every investor should do their own research and consider their own risk.",
"ideas": [
{"title": "Study past winners to find future ones",
 "body": [
  "O'Neil's approach starts with history. Instead of beginning with an opinion about what should work, he and his team studied hundreds of the market's biggest winners over many decades. They looked at each stock just before its big rise and asked: what did its earnings, sales, chart and market conditions look like at that moment?",
  "The result was a set of common traits that kept appearing. Big winners usually had strongly rising earnings, a new product or change in the business, strong demand from large investors and a healthy overall market. These patterns repeated across different decades and industries.",
  "This idea is useful for any investor. Rather than buying a stock because it looks cheap or because a friend recommended it, you compare it with the profile of past winners. If it shares many of their traits, it deserves a closer look. If it shares few, it may not be the leader you are hoping for.",
  "In India, you can see similar patterns in stocks that became multi-baggers during strong market phases. Many of them had fast-growing earnings, an expanding market and growing institutional interest before their biggest moves, not after."
 ],
 "takeaway": "Big winning stocks tend to share common traits before they rise. Use history as a guide rather than opinions or tips.",
 "action": "Pick one stock that rose strongly in the last few years and look at its quarterly earnings before the rise. Note what you see."},
{"title": "C: Strong current quarterly earnings",
 "body": [
  "The first letter, C, stands for current quarterly earnings. O'Neil found that most big winners showed a sharp rise in earnings per share in the latest quarter compared with the same quarter a year earlier. He looked for increases of at least 25 percent, and often much more.",
  "Comparing with the same quarter of the previous year matters because many businesses are seasonal. A retailer in India may always do well in the festive quarter. Comparing October to December this year with the same months last year removes that seasonal effect and shows real growth.",
  "O'Neil also preferred earnings growth that was speeding up over recent quarters, not slowing down. A company whose growth went from 20 percent to 35 percent to 50 percent shows rising momentum. He also wanted sales to grow, not just profits, because profits from cost cutting alone cannot last forever.",
  "He warned against one-time gains, such as profit from selling land or a tax benefit. These can make a quarter look strong without any real improvement in the business. Always check where the earnings came from."
 ],
 "takeaway": "Look for strong, ideally accelerating, growth in the latest quarter's earnings and sales compared with a year ago.",
 "action": "For a stock you follow, compare its last quarter's earnings per share with the same quarter last year and calculate the growth."},
{"title": "A: Strong annual earnings growth",
 "body": [
  "The second letter, A, stands for annual earnings. One good quarter could be a fluke. O'Neil wanted to see a track record of solid earnings growth over the last three years, often 25 percent or more per year, with each year better than the one before.",
  "This test filters out companies that had one lucky quarter or a temporary boom. A business that has grown steadily for several years usually has something real driving it, such as a popular product, a strong brand or an expanding market.",
  "O'Neil also looked at return on equity, a measure of how efficiently a company turns shareholders' money into profit. Higher return on equity usually points to a better-run business with an edge over competitors.",
  "Together, the C and A tests ask a simple question: is this company's profit growing strongly now, and has it been growing for a while? If the answer to both is yes, you may be looking at a real growth business rather than a short-term story."
 ],
 "takeaway": "Back strong recent earnings with a multi-year record of growth and good return on equity to avoid one-time stories.",
 "action": "Check three years of annual earnings for a stock you like. Is each year higher than the last?"},
{"title": "N: Something new drives the big move",
 "body": [
  "The N in CAN SLIM stands for new. O'Neil found that big winners almost always had something new behind them: a new product, a new service, new management, a new industry trend or a new way of doing business. Something had changed that gave the company a fresh path to growth.",
  "Think of companies that grew rapidly when digital payments, quick commerce or affordable mobile data spread across India. The new trend created a large opportunity, and the companies best placed to serve it saw their earnings and stock prices rise.",
  "N also includes something less obvious: a new price high. O'Neil observed that many investors like to buy stocks near their lows because they feel cheap. But big winners usually start their major rise by moving to new highs after a period of consolidation. To many people, buying near a high feels wrong, yet history showed it often worked.",
  "The reason is simple. A stock making new highs has no unhappy holders above it waiting to sell at break-even. A stock far below its old high has many trapped buyers who will sell as soon as they get their money back."
 ],
 "takeaway": "Big winners usually have something new driving growth, and they often begin their biggest moves from new price highs, not lows.",
 "action": "For any growth stock you study, write down in one sentence what is new about the business today."},
{"title": "S and L: Supply, demand and the leaders",
 "body": [
  "S stands for supply and demand. A stock price rises when demand from buyers exceeds the supply of shares. O'Neil paid attention to trading volume, the number of shares traded. A price rise on heavy volume suggests strong buying interest, often from large investors. A rise on thin volume is less convincing.",
  "He also noted that companies buying back their own shares reduce supply, which can support the price, and that very large share counts need much more demand to move. Volume is like the footprints of big money. Learning to read it helps you see what institutions might be doing.",
  "L stands for leader or laggard. O'Neil urged investors to buy the leading stocks in leading industries, not the cheaper, weaker companies that lag behind. In any strong sector, there are usually one or two companies with the best growth, the best products and the strongest price performance. Those are where the big gains tend to come from.",
  "Many investors buy the second or third company in a sector because it looks cheaper. O'Neil's research suggests that this is often a mistake. Laggards are usually cheaper for a reason, and they rarely become the big winners."
 ],
 "takeaway": "Watch volume to see real demand, and focus on the leading companies in leading sectors instead of cheaper laggards.",
 "action": "Pick a sector you like and identify the one company with the strongest earnings growth and price performance in it."},
{"title": "I and M: Big investors and the overall market",
 "body": [
  "I stands for institutional sponsorship. Large investors such as mutual funds, insurance companies and foreign funds buy in huge amounts, and their buying moves prices. O'Neil liked to see a stock owned by some good-quality institutions, with that ownership growing over time.",
  "Too little institutional interest may mean the stock is overlooked or has problems. Too much may mean there is little room left for new buyers. In India, you can check shareholding patterns every quarter to see whether mutual funds and foreign investors are increasing or reducing their holdings.",
  "M stands for market direction, and O'Neil considered it one of the most important letters. Most stocks follow the general market. Even the best stock struggles in a falling market. He estimated that a large share of stocks fall when the overall market enters a downtrend.",
  "So before buying, he looked at the main indices, like the Nifty or Sensex here, to judge whether the market was in an uptrend, under pressure or in a correction. Buying aggressively in a weak market is like swimming against a strong current."
 ],
 "takeaway": "Growing ownership by quality institutions supports a stock, and the overall market direction affects almost every stock.",
 "action": "Before your next stock purchase, look at the Nifty chart and decide: is the market trending up, sideways or down?"},
{"title": "Read the market's health from the indices",
 "body": [
  "Because the M in CAN SLIM is so important, O'Neil gave practical ways to judge the market's health. One signal he watched was what he called distribution days: days when a major index falls noticeably on higher volume than the previous day. This suggests that large investors are selling.",
  "A few distribution days spread over several weeks are normal. But when they start to cluster, say four or five within a few weeks, the market may be close to a top. At that point O'Neil would stop buying new stocks, tighten his selling rules and raise cash.",
  "He also described how new uptrends begin. After a correction, the index usually makes a low, bounces for a few days, and then posts a strong gain on higher volume, which he called a follow-through day. This does not guarantee a new uptrend, but most strong rallies start with one.",
  "For an Indian investor, this means watching the Nifty and Sensex not just for price but also for volume and behaviour. Is the index rising on strong participation, or falling on heavy selling? Are the leading stocks holding up, or breaking down one after another?",
  "The broader point is humility. No matter how good your stock picks are, you should respect the market's message. Raising cash in a weakening market may feel like missing out, but it protects your capital for the next real uptrend."
 ],
 "takeaway": "Watch the indices for clusters of heavy selling days and for strong follow-through days, and adjust how much you invest accordingly.",
 "action": "For the next month, note each day the Nifty falls on higher volume than the day before. See whether they start to cluster."},
{"title": "Buy at the right time from a sound base",
 "body": [
  "O'Neil did not only care about which stock to buy, but also when. He studied price charts of past winners and found that before their big rises, many formed recognisable patterns, where the price moved sideways for several weeks while the stock digested earlier gains. He called these bases.",
  "One famous pattern is the cup with handle. The price drops and then recovers in a rounded shape like a cup, followed by a smaller dip, the handle, before breaking out to new highs. Other bases include flat bases and double bottoms. The common idea is a period of calm consolidation before a strong move.",
  "O'Neil's ideal buy point was when the price broke out above the top of the base on strong volume. Buying much higher than that point, after the stock had already run up, increased risk because a normal pullback could cause a big loss.",
  "Chart patterns are not magic, and they fail sometimes. But they help you avoid two common errors: buying too early, before the stock is ready, and buying too late, after the move has already happened."
 ],
 "takeaway": "Buy when a strong stock breaks out from a healthy base on good volume, and avoid chasing it far above that point.",
 "action": "Look at the chart of a stock that recently hit a new high and see if you can spot the base it formed beforehand."},
{"title": "Cut every loss quickly",
 "body": [
  "The rule O'Neil is most famous for is simple: cut every loss when it reaches 7 to 8 percent below your purchase price, with no exceptions. He believed this one rule could save investors from the large losses that destroy portfolios.",
  "The maths explains why. A 10 percent loss needs an 11 percent gain to recover. A 50 percent loss needs a 100 percent gain. Small losses are easy to recover from. Big ones can take years or never be recovered. Cutting losses early keeps you in the game.",
  "Most people find this rule painful because selling at a loss feels like admitting a mistake. They hope the stock will come back. O'Neil compared his rule to buying insurance. You pay a small cost each time to protect yourself from a disaster.",
  "He also pointed out that even the best investors are wrong often. Success does not come from always being right but from losing little when wrong and gaining a lot when right. The 7 to 8 percent rule makes that possible."
 ],
 "takeaway": "Sell any stock that falls 7 to 8 percent below your purchase price. Small losses are easy to recover; big losses can be ruinous.",
 "action": "Write the 7 to 8 percent loss level next to each stock you hold. Decide now what you will do if it is reached."},
{"title": "Take profits with a plan",
 "body": [
  "O'Neil believed that selling well is just as important as buying well. Many investors watch a good gain turn into a loss because they have no plan for taking profits. He suggested a practical rule: consider taking profits when a stock is up around 20 to 25 percent from a proper buy point.",
  "There was an important exception. If a stock rose 20 percent very quickly, within a few weeks of a breakout, he would often hold it longer, because such fast moves can signal a true market leader with much more room to run.",
  "He also listed warning signs that a big winner might be near its top: a sudden, very steep price rise after a long advance, unusually heavy volume without further progress, or the stock breaking down sharply below important price levels.",
  "The broader lesson is that you need rules for both buying and selling, written down before emotions take over. Without a selling plan, greed and hope make the decisions."
 ],
 "takeaway": "Have a written plan for taking profits, typically around 20 to 25 percent, while letting very fast movers run longer.",
 "action": "For each stock you hold, write a profit-taking target and the signs that would make you sell before reaching it."},
{"title": "Avoid common investor mistakes",
 "body": [
  "O'Neil listed many mistakes that hurt ordinary investors. Some of the most common are holding losers too long, buying on the way down because a stock looks cheap, buying weak low-priced stocks hoping for a quick jump, and acting on tips and rumours without checking the facts.",
  "He was especially critical of averaging down, which means buying more of a stock as it falls to lower your average cost. This feels clever but often adds money to a losing idea. He preferred the opposite: adding small amounts to winners after they prove themselves.",
  "Another mistake is owning too many stocks. An investor with thirty small holdings cannot follow each one closely, and the good performers are diluted by the weak ones. O'Neil suggested concentrating on a smaller number of strong stocks you understand well, while still spreading risk sensibly.",
  "Finally, he warned against letting emotions or ego take over. The market does not care about your purchase price, your opinion or your hopes. It only reflects supply and demand."
 ],
 "takeaway": "Avoid averaging down, chasing tips, buying weak cheap stocks and spreading too thin. Add to winners, not losers.",
 "action": "Review your portfolio and list any stocks you have averaged down on. Ask honestly whether you would buy them fresh today."},
{"title": "Follow a system and keep learning",
 "body": [
  "The final message of the book is that successful investing requires a disciplined system and constant learning. O'Neil encouraged investors to keep records of every buy and sell, then study their past decisions at the end of each year.",
  "This post-analysis often reveals patterns. Perhaps you tend to buy too late, sell winners too early or ignore weak market conditions. Seeing these mistakes clearly is the first step to fixing them. O'Neil said his own biggest improvements came from studying his own errors.",
  "He also reminded readers that no system works perfectly all the time. There will be periods when the market is choppy and the method produces small losses. Sticking to the rules, especially the loss-cutting rule, keeps these periods manageable until a strong trend appears.",
  "For Indian investors, applying these ideas means using quarterly results, shareholding data and price charts together, while respecting the market trend. It takes effort, but it replaces guesswork with a clear, repeatable process."
 ],
 "takeaway": "Use a written system, keep records of every trade and review them regularly. Your own mistakes are your best teacher.",
 "action": "Start a simple spreadsheet with date, stock, buy price, reason, sell price and lesson for every investment you make."}
],
"closing": "How to Make Money in Stocks offers a complete, rule-based method built on the study of past market winners. The CAN SLIM checklist helps you find companies with strong earnings, something new, real demand, institutional support and a healthy market behind them. Buying at the right point and cutting losses at 7 to 8 percent protect you when you are wrong, while a profit-taking plan helps you keep gains. Remember that investing in stocks involves risk, and this summary is education, not a recommendation. If these ideas helped you, the full book includes many chart examples and detailed rules. It is well worth reading in full.",
"quiz": [
 {"q": "What does the M in CAN SLIM stand for?", "options": ["Management quality", "Market direction", "Monthly sales", "Moving averages"], "answer": 1},
 {"q": "What is O'Neil's rule for cutting losses?", "options": ["Sell at a 20 percent loss", "Never sell at a loss", "Sell when a stock falls 7 to 8 percent below the buy price", "Average down until it recovers"], "answer": 2},
 {"q": "Why did O'Neil prefer buying stocks near new highs?", "options": ["They are always cheaper", "There are no trapped sellers waiting to break even above the price", "Brokers charge less", "Dividends are higher"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
