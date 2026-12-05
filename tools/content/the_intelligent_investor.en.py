import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=The+Intelligent+Investor+Benjamin+Graham",
"intro": "The Intelligent Investor by Benjamin Graham, first published in 1949, is often called the most important book ever written on investing. Graham was a professor and fund manager who taught Warren Buffett. He did not offer tips or tricks to get rich quickly. Instead, he taught a way of thinking: treat shares as parts of real businesses, never pay too much, protect yourself against mistakes, and control your emotions when markets swing wildly. This summary explains the book's key ideas in simple words, using examples from Indian markets such as the Nifty, mutual funds and listed companies. Graham's own examples come from American markets of his time, but his principles apply anywhere. This is general education about investing principles, not a recommendation to buy or sell any security.",
"ideas": [
{"title": "Investing is different from speculating",
 "body": [
  "Graham starts by drawing a clear line. An investment operation is one which, after careful analysis, promises safety of principal and an adequate return. Anything that does not meet these tests is speculation. Many people think they are investing when they are really speculating.",
  "Buying a stock because its price has been rising, because a friend said it will double or because it is trending on social media is speculation. You are betting on price movements, not on the value of the business. Buying a share after studying the company's earnings, debt and price, with a margin of safety, is closer to investing.",
  "Graham did not say speculation is always wrong. He said you must know which one you are doing. If you want to speculate, keep it to a small amount of money in a separate account, and never mix it with your serious long-term savings.",
  "Many Indian investors learned this lesson during booms in small-cap stocks, IPOs or futures and options trading. People who thought they were investing were actually speculating with borrowed money or their entire savings, and they suffered heavy losses when prices fell.",
  "Being honest with yourself about this difference is the first step to becoming an intelligent investor. Graham also pointed out that borrowing to buy shares turns even a sensible purchase into speculation, because a temporary fall can force you to sell at the worst moment."
 ],
 "takeaway": "Investing means careful analysis, safety of capital and a reasonable return. Know when you are speculating, and keep that money small and separate.",
 "action": "Look at each holding you own and label it honestly: investment or speculation. Check how much of your money is in each."},
{"title": "Meet Mr. Market",
 "body": [
  "Graham's most famous idea is a character called Mr. Market. Imagine you own a share in a business with a partner named Mr. Market. Every day, he tells you what he thinks your share is worth and offers to buy yours or sell you his at that price.",
  "Mr. Market is emotional. Some days he is excited and quotes a very high price. Other days he is gloomy and quotes a very low price. His mood changes often, and his prices often have little to do with the actual value of the business.",
  "The intelligent investor does not let Mr. Market's moods control his decisions. When Mr. Market offers a ridiculously high price, you can sell to him. When he offers a very low price, you can buy from him. On most days, you can simply ignore him.",
  "The danger is when you start believing Mr. Market's moods. When prices fall sharply, many investors panic and sell at low prices. When prices rise strongly, they get excited and buy at high prices. They let Mr. Market decide for them, which is the opposite of what Graham advises.",
  "Thinking of the market as an emotional business partner rather than a judge of value can bring a lot of calm. A falling price is not a verdict on your intelligence. It is just Mr. Market having a bad day. Graham noted that the investor who owns sound businesses is in a better position than a trader, because he never has to sell at Mr. Market's price. He can wait for a better day."
 ],
 "takeaway": "The market is like an emotional partner offering prices every day. Use his mood swings to your advantage instead of following them.",
 "action": "Next time the market falls sharply, write down what has changed in the businesses you own, not just in their prices."},
{"title": "Always demand a margin of safety",
 "body": [
  "Graham said that if he had to sum up sound investing in three words, they would be margin of safety. This means buying a security only when its price is clearly below your estimate of its true value. The gap between value and price protects you if your estimate is wrong or if bad luck strikes.",
  "Think of an engineer designing a bridge that must carry 10,000 kilograms. He does not design it to hold exactly 10,000. He designs it to hold 30,000. That extra strength protects against mistakes and unexpected loads. Investing works the same way.",
  "If you believe a company is worth 1,000 rupees per share, a margin of safety means buying only at a much lower price, perhaps 600 or 700. If your estimate turns out to be too high, you may still not lose money. If it is right, you earn a good return.",
  "Margin of safety also applies to other parts of finance. Keeping an emergency fund, avoiding heavy debt and diversifying are all ways to build safety into your life.",
  "The idea is humble at its core. Graham admits that no one can predict the future accurately. Instead of trying to be precise, he builds in room for error. Graham also noted that diversification adds to the margin of safety. Even with a cushion on each stock, some will disappoint. Owning a reasonable number of them means the winners can make up for the losers."
 ],
 "takeaway": "Buy only when the price is well below your estimate of value. The gap protects you when you are wrong.",
 "action": "For any stock you are considering, estimate its value roughly. Decide on a lower price at which you would buy, and wait for it."},
{"title": "Defensive or enterprising: choose your path",
 "body": [
  "Graham divides investors into two types. The defensive investor wants safety and freedom from bother and effort. The enterprising investor is willing to spend time and effort to get better returns. The right choice depends on your temperament, knowledge and available time, not on your intelligence.",
  "For the defensive investor, Graham recommends a simple approach: a mix of high-quality bonds and a diversified group of large, financially strong companies, bought at reasonable prices and held for the long term. Today, many experts would say a low-cost index fund does this job well.",
  "The enterprising investor can search for undervalued stocks, special situations and bargains that others ignore. But this requires real work: reading annual reports, analysing financial statements and keeping emotions under control.",
  "Graham warns against being halfway between the two. Many people want enterprising returns with defensive effort. They pick stocks based on news and tips without doing the analysis. This usually leads to poor results.",
  "Most busy professionals, he would say, should accept being defensive investors. There is no shame in it. A disciplined, simple approach often beats a half-hearted attempt at being clever."
 ],
 "takeaway": "Choose clearly between a simple, low-effort defensive approach and a demanding enterprising one. Being stuck in between is costly.",
 "action": "Honestly estimate how many hours a week you can spend studying investments. If it is very few, choose the defensive path."},
{"title": "A simple mix of shares and bonds",
 "body": [
  "For defensive investors, Graham suggests dividing money between stocks and high-grade bonds. A basic rule is to keep between 25 and 75 percent in stocks, with the rest in bonds. A neutral split of 50:50 is a good starting point.",
  "When stocks look very expensive, you can move closer to 25 percent in stocks. When they look very cheap, you can move closer to 75 percent. This approach forces you to sell some stocks when they are high and buy when they are low.",
  "Regular rebalancing is key. If stocks rise strongly and your mix moves to 65:35, you sell some stocks and buy bonds to return to 50:50. This feels uncomfortable, because you are selling what is doing well, but it locks in gains and controls risk.",
  "For Indian investors, this might mean a mix of equity mutual funds or index funds with debt funds, fixed deposits, PPF or government bonds. The exact products matter less than the discipline of keeping a sensible balance.",
  "This simple plan protects you from going all-in on stocks at market tops or running entirely to cash at bottoms. It also gives you something useful to do when markets swing, which is far better than reacting with panic or excitement. Many investors find that a once-a-year rebalancing date, such as their birthday or the start of the financial year, makes the habit easy to remember."
 ],
 "takeaway": "Keep a balance between stocks and safer bonds, typically between 25 and 75 percent in stocks, and rebalance regularly.",
 "action": "Check your current mix of equity and debt. Decide your target split and when you will rebalance each year."},
{"title": "Rupee-cost averaging takes emotion out",
 "body": [
  "Graham supported a method called dollar-cost averaging. In India, we usually call it a systematic investment plan, or SIP. You invest a fixed amount at regular intervals, regardless of whether the market is up or down.",
  "This method has two benefits. First, you buy more units when prices are low and fewer when prices are high, which can lower your average cost over time. Second, and more importantly, it removes the need to predict the market. You do not need to wait for the perfect moment.",
  "Many investors fail because they try to time the market. They wait for a fall that never comes, or they stop investing during a fall because they are afraid. An SIP keeps you investing through all conditions.",
  "Graham warned that the method works only if you stick with it, especially during bad markets. Stopping your SIP when the market falls defeats its purpose, because those are exactly the times when you buy at lower prices.",
  "For salaried people, an automatic SIP on salary day fits naturally into life and builds wealth steadily without daily decisions."
 ],
 "takeaway": "Investing a fixed amount regularly removes the need to time the market. The key is to continue through bad markets.",
 "action": "If you have an SIP, commit in writing that you will not stop it during the next market fall."},
{"title": "Focus on the business, not the price",
 "body": [
  "Graham reminds us that a share is not just a ticker symbol that moves up and down. It represents part ownership of a real business. The long-term value of your share depends on how that business performs: its earnings, assets, debt and management.",
  "When you buy a share of a company, ask the same questions you would ask before buying a small shop in your neighbourhood. How much does it earn? Is it growing? Does it have debt? Is the owner honest? Am I paying a fair price?",
  "Graham suggests looking for companies with a long record of profits, steady dividends, reasonable debt and a price that is not too high compared with earnings and assets. For defensive investors, he set simple filters, such as a price-to-earnings ratio that is not excessive.",
  "This approach protects you from buying popular stories at any price. A company can have an exciting product and still be a poor investment if you pay far too much for it.",
  "Over the long run, share prices tend to follow business performance. In the short run, they follow emotion. Focusing on the business helps you stay patient while emotions settle. Graham sometimes described the market as a voting machine in the short run and a weighing machine in the long run: popularity decides prices for a while, but real business results decide them in the end."
 ],
 "takeaway": "Treat a share as part of a real business. Study its earnings, debt and management, and pay a sensible price.",
 "action": "For one stock you own, find its earnings, debt and price-to-earnings ratio. Ask if you would buy the whole business at that price."},
{"title": "Beware of hot stocks and popular stories",
 "body": [
  "Graham warns repeatedly against buying what is popular. When a sector or a stock becomes the talk of the town, its price usually already reflects great expectations. Even good companies can be poor investments if bought at excessive prices.",
  "He saw many booms and busts. New industries such as airlines and technology attracted huge enthusiasm. Many investors lost money not because the industries failed, but because they paid too much, and most individual companies did not survive.",
  "Initial public offerings, he noted, are often priced to benefit the sellers, not the buyers. Companies and their bankers choose times when the market is excited to sell shares at high prices.",
  "In India, investors have seen similar waves of enthusiasm in different sectors and IPOs. The lesson is not to avoid new sectors altogether, but to apply the same discipline of value and margin of safety, no matter how exciting the story.",
  "If everyone is talking about a stock, ask: what price am I paying for this excitement? Graham observed that the stocks with the most exciting prospects are often the most dangerous to buy, precisely because everyone already expects so much from them. Even a small disappointment can then cause a large fall in price."
 ],
 "takeaway": "Popular stories often come with high prices. Apply the same value discipline to hot sectors and IPOs as to anything else.",
 "action": "Before buying any IPO or trending stock, write down its valuation and compare it with similar listed companies."},
{"title": "Control your own behaviour",
 "body": [
  "Graham wrote that the investor's chief problem, and even his worst enemy, is likely to be himself. Most investing mistakes come not from lack of knowledge but from fear, greed, impatience and overconfidence.",
  "Investors tend to buy after prices rise and sell after prices fall. They follow the crowd, react to news headlines and check their portfolios too often. Each of these habits leads to poor timing and lower returns.",
  "Graham's solution is to set clear rules and follow them. Decide in advance your asset mix, your criteria for buying, and when you will rebalance. Write them down. When emotions rise, follow the rules, not your feelings.",
  "He also noted that an investor's results depend more on the effort and discipline he applies than on how clever he is. A person of average intelligence with good habits can outperform a brilliant person who acts on impulse.",
  "Checking your portfolio less often can help. Daily price movements are mostly noise. Looking every day makes you more likely to react to that noise. A once-a-month review is usually more than enough for a long-term investor."
 ],
 "takeaway": "Your biggest investing risk is your own emotions. Clear written rules and less frequent checking protect you from yourself.",
 "action": "Remove stock price notifications from your phone and decide on one fixed day each month to review your portfolio."},
{"title": "Keep costs and fees low",
 "body": [
  "Graham was sceptical of paying high fees for investment advice and frequent trading. Every rupee paid in commissions, fees and taxes is a rupee that does not compound for you.",
  "Over long periods, even small differences in costs make a big difference. A fund charging 1.5 percent a year more than another can leave you with much less money after twenty or thirty years.",
  "This is one reason many modern followers of Graham's ideas prefer low-cost index funds for the defensive part of their portfolio. They spread money across many companies at very low cost, matching the market's return without paying for expensive stock picking.",
  "Frequent trading also adds costs: brokerage, taxes on short-term gains and the spread between buying and selling prices. Graham's patient approach naturally reduces these costs.",
  "Choosing low-cost products and trading less is one of the easiest ways to improve your returns, because it is fully in your control. Unlike market returns, costs are certain."
 ],
 "takeaway": "Fees and frequent trading quietly eat your returns. Low-cost products and patience keep more of your money compounding.",
 "action": "Check the expense ratio of each mutual fund you hold. If there are cheaper funds doing the same job, consider switching."},
{"title": "Patience and independent thinking",
 "body": [
  "Graham encouraged investors to think independently. You are neither right nor wrong because the crowd agrees with you. You are right because your facts and reasoning are right.",
  "This requires courage. Buying when others are fearful or not buying when others are excited can feel lonely. But many of the best opportunities appear exactly when the crowd is most emotional.",
  "Patience is equally important. Graham said that the market may ignore value for a long time, but eventually prices tend to move towards value. An investor who has bought with a margin of safety can afford to wait.",
  "For many Indian investors, the urge for quick results is strong, especially when friends share stories of fast gains. Graham's approach is slower, but it is designed to protect you from big losses and to deliver steady results over time. Slow and steady compounding, protected from big losses, is how most lasting wealth is actually built.",
  "Investing, he believed, is most intelligent when it is most businesslike: careful, patient and based on facts, not excitement."
 ],
 "takeaway": "Think for yourself, base decisions on facts, and give value time to show. Patience is a core part of intelligent investing.",
 "action": "Write your reasons for each investment in one paragraph. Re-read it whenever you feel the urge to follow the crowd."}
],
"closing": "The Intelligent Investor teaches that successful investing is about sound principles and steady behaviour, not predictions or tips. Know the difference between investing and speculating, treat the market's mood swings as opportunities, always demand a margin of safety, choose a clear defensive or enterprising path, keep a balanced mix, invest regularly, focus on real businesses, avoid hype, control your emotions, keep costs low and think independently. Investing in markets involves risk, and this summary is education, not advice. If these ideas helped you, the full book, especially with modern commentary, is well worth reading in full.",
"quiz": [
 {"q": "What is 'Mr. Market' in Graham's story?", "options": ["A famous broker", "An emotional partner who offers prices that swing with his moods", "A government regulator", "A stock index"], "answer": 1},
 {"q": "What does 'margin of safety' mean?", "options": ["Buying only on margin", "Buying well below your estimate of value to protect against errors", "Keeping all money in cash", "Selling when prices fall 10 percent"], "answer": 1},
 {"q": "According to Graham, who is often the investor's worst enemy?", "options": ["The government", "Brokers", "The investor himself", "Foreign investors"], "answer": 2}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
