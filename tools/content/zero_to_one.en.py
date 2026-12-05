import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=Zero+to+One+Peter+Thiel",
"intro": "Zero to One by Peter Thiel, written with Blake Masters, grew out of a course Thiel taught at Stanford University about start-ups. Thiel co-founded PayPal and was an early investor in several famous technology companies. His central idea is that real progress comes from creating something new, going from zero to one, rather than copying what already exists, going from one to many. The book challenges common business beliefs about competition, lean planning and luck, and it asks founders to think boldly about the future. This summary explains its main ideas in simple words, with examples from India's start-up world, from payments and food delivery to software-as-a-service companies. Whether you are building a company, working in one or simply curious about how new businesses create value, these ideas offer a fresh way to think.",
"ideas": [
{"title": "Create something new instead of copying",
 "body": [
  "Thiel distinguishes two kinds of progress. Horizontal progress means copying things that already work and spreading them, going from one to many. Vertical progress means doing new things, going from zero to one. Globalisation is mostly horizontal progress, while new technology is vertical progress.",
  "Copying has value. Bringing a proven idea to a new market can help many people. But Thiel argues that the biggest breakthroughs come from creating something that did not exist before. Every time someone builds a truly new product, the world gains something it never had.",
  "He opens the book with a question he likes to ask in interviews: what important truth do very few people agree with you on? It is hard to answer because it requires original thinking. Most people simply repeat popular opinions. A good answer reveals a belief about the future that others have missed.",
  "For founders in India, the lesson is not to ignore successful global models, but to ask whether there is a deeper problem nobody is solving well. The most valuable companies often start from a unique insight rather than from copying a foreign success.",
  "Thiel also warns that the next great company will not look like the last one. The next Google will not make a search engine. If you copy the past, you miss the future."
 ],
 "takeaway": "The greatest value comes from creating something truly new, not from copying what already works.",
 "action": "Write your answer to Thiel's question: what important truth do very few people agree with you on?"},
{"title": "Competition destroys profits; aim for monopoly",
 "body": [
  "Thiel makes a bold claim: competition is for losers. In a perfectly competitive market, many companies sell similar products, prices fall and profits shrink close to zero. Businesses spend their energy fighting each other instead of creating value.",
  "Think of the many small restaurants on one busy street in Delhi, each offering similar food at similar prices. They struggle to make good profits because customers can easily switch. Compare that with a company that offers something nobody else can, which can earn strong profits and invest in the future.",
  "Thiel uses the word monopoly in a specific sense. He does not mean illegal practices or harming customers. He means a company so good at what it does that no other firm can offer a close substitute. Such a company can plan for the long term, treat employees well and keep innovating.",
  "He notes that companies often misdescribe their markets. Monopolies pretend to be in huge, competitive markets to avoid attention, while competitive businesses pretend to be unique by defining their market very narrowly. Being honest about your real market is essential.",
  "The lesson for founders is to look for markets where you can be clearly the best, rather than entering crowded fights where everyone looks the same."
 ],
 "takeaway": "Intense competition drives profits to zero. Build something so good and different that there is no close substitute.",
 "action": "Describe your business or idea in one line. Then ask: what would make customers unable to find a close substitute?"},
{"title": "What makes a lasting monopoly",
 "body": [
  "Thiel lists four features that many lasting monopolies share. The first is proprietary technology. Your product should be much better than the next best option, ideally ten times better in some important way. Small improvements are easily copied; big ones create real advantage.",
  "The second is network effects, where a product becomes more valuable as more people use it. Payment apps and messaging apps are good examples. Each new user makes the network more useful for everyone else. But network businesses must start small, because the network is worthless until enough people join.",
  "The third is economies of scale. Some businesses become stronger as they grow, because their fixed costs are spread over more customers. Software companies, for example, can serve millions of extra users at little extra cost.",
  "The fourth is branding. A strong brand can create loyalty, but Thiel warns that branding alone is not enough. It works best when built on real substance underneath.",
  "A company with several of these features can defend its position for many years. Thiel advises founders to think about how their business will build these strengths over time, not just how it will start."
 ],
 "takeaway": "Lasting monopolies usually combine much better technology, network effects, economies of scale and a strong brand.",
 "action": "Score your idea from 1 to 5 on each of the four features. Pick the weakest one and think how to strengthen it."},
{"title": "Start small and dominate a niche",
 "body": [
  "Thiel advises start-ups to begin with a very small market and dominate it before expanding. It is easier to win a large share of a small market than a small share of a huge market. A small market with a clear group of customers lets you build a strong product and reputation quickly.",
  "He gives the example of early online marketplaces that first focused on a narrow group of passionate users, then expanded to related categories. Many successful Indian start-ups followed a similar path, starting in one city or one category before growing.",
  "The mistake many founders make is to target a giant market from day one, claiming that capturing even one percent will make them rich. But in a large market, you face many competitors, and it is hard to stand out. One percent of a huge market is often much harder to win than it sounds.",
  "Once you dominate a niche, you can expand step by step into adjacent markets, using your strengths and customer base. Each new market should be only slightly larger than the last.",
  "Thiel also cautions against disruption as a goal. Fighting large incumbents head-on invites a costly battle. It is often better to create a new market than to attack an existing one directly."
 ],
 "takeaway": "Win a small, well-defined market completely, then expand gradually into nearby markets.",
 "action": "Define the smallest group of customers who would love your product most. Write down how you could serve them better than anyone."},
{"title": "The future is not a lottery",
 "body": [
  "Thiel argues that people today often see the future as random and uncertain, something you cannot plan. This view encourages people to keep options open and avoid commitment. Thiel believes this is a mistake. He says success is not just luck, and the future can be shaped by people with definite plans.",
  "He describes four attitudes towards the future. Some people are definite optimists: they believe the future will be better and have specific plans to make it so. Others are indefinite optimists: they expect things to improve but have no clear plan. There are also definite and indefinite pessimists.",
  "Thiel thinks too many people and institutions today are indefinite optimists. They expect growth but invest in diversification and short-term gains instead of bold long-term projects. Founders, he says, should be definite optimists, with a clear vision and a long-term plan.",
  "This does not mean being rigid. Plans can change. But having a definite plan focuses effort and inspires others. A vague hope that something good will happen rarely builds anything great.",
  "For individuals, this idea encourages committing deeply to a path rather than collecting many shallow options. Mastery in one area often creates more value than being average at many."
 ],
 "takeaway": "Treat the future as something you can shape with definite plans, not a lottery to be left to chance.",
 "action": "Write a definite plan for one goal: what you will build or achieve in five years and the first three steps."},
{"title": "Power law: a few bets drive most results",
 "body": [
  "Thiel explains that venture capital follows the power law. A few investments produce most of the returns, while most investments return little or nothing. In many funds, the single best investment returns more than all the others combined.",
  "This means investors should only back companies that have the potential to return the entire fund. A start-up that might be a modest success is not enough. Investors need to look for the rare companies that can become very large.",
  "The power law applies beyond investing. In careers, a few decisions often matter most. In companies, a few products or customers often bring most of the revenue. Recognising this helps you focus on what truly matters.",
  "Thiel also applies it to individuals. He suggests that people should not diversify their efforts too widely. Instead, they should think carefully about what they are good at and focus on the one thing where they can make the biggest difference.",
  "Understanding the power law can feel uncomfortable, because it means most efforts will not produce big results. But it also means that a few right choices can change everything."
 ],
 "takeaway": "A few bets produce most of the results in investing, business and careers. Focus on the opportunities with the greatest potential.",
 "action": "List your current projects or customers. Identify the one or two that bring most of your results and give them more attention."},
{"title": "Secrets are still waiting to be found",
 "body": [
  "Thiel believes there are still many secrets left in the world: important truths that are not yet widely known. Some secrets are about nature, waiting to be discovered by science. Others are about people, things they do not tell each other or truths society prefers to ignore.",
  "Many people believe all the big discoveries have already been made. Thiel calls this a dangerous belief, because if you think there are no secrets, you will not look for them. Great companies are often built on a secret that others overlooked.",
  "For example, the founders of some successful companies noticed that people were willing to rent out spare rooms or ride in strangers' cars, something many thought would never work. They saw a truth that others dismissed.",
  "Thiel suggests looking in places others ignore, asking questions others avoid and paying attention to things that seem strange or unexplained. The best secrets often look obvious after they are revealed.",
  "Founders should also be careful about sharing secrets too widely. A secret is valuable precisely because others do not know it."
 ],
 "takeaway": "Important undiscovered truths still exist. Great businesses often begin from a secret others overlooked.",
 "action": "Spend 15 minutes listing problems people around you complain about but nobody solves well. Look for a hidden truth in one."},
{"title": "Get the foundations right",
 "body": [
  "Thiel states what he calls Thiel's law: a start-up messed up at its foundation cannot be fixed. Early decisions about co-founders, ownership and roles are very hard to change later.",
  "Choosing co-founders is like getting married. Founders should know each other well and have a shared vision and trust. Fights between co-founders destroy many promising companies.",
  "He also discusses the importance of aligning ownership, possession and control. Ownership is who owns the equity, possession is who runs the company day to day, and control is who governs it formally. Problems arise when these are badly misaligned.",
  "Thiel prefers that everyone in a start-up be fully committed. He is cautious about part-time employees, consultants and remote arrangements in the early days, because commitment and close collaboration matter so much.",
  "He suggests paying founders and early employees modest salaries and giving them equity instead. This aligns everyone with the long-term success of the company rather than short-term income."
 ],
 "takeaway": "Early choices about co-founders, ownership and commitment shape a start-up's future and are very hard to fix later.",
 "action": "If you plan to start something with a partner, write down your shared vision, roles and how you will resolve disagreements."},
{"title": "Build a strong, unique culture",
 "body": [
  "Thiel argues that company culture is not about free snacks or table tennis. It is about people who share a mission and work well together. A start-up should feel like a group of people who believe in the same important cause.",
  "When hiring, he suggests asking why a talented person would join your company instead of a big, established firm. The answer should be about your mission and your team, not just salary or perks.",
  "He also suggests giving each person one clear responsibility. When roles overlap, people compete with each other. When each person owns a distinct area, they collaborate more and conflict less.",
  "Thiel describes successful start-ups as having a slightly cult-like quality: people deeply committed to a shared vision, even if outsiders find it strange. The opposite, a group of consultants with no shared commitment, rarely builds anything great.",
  "For managers in larger companies, the lesson still applies. Clear roles, a meaningful mission and careful hiring create teams that perform far better than a group of individuals chasing separate goals."
 ],
 "takeaway": "Great culture comes from a shared mission, careful hiring and clear individual responsibilities, not perks.",
 "action": "Write one sentence explaining why a talented person should join your team. If it is only about money, rethink the mission."},
{"title": "Distribution matters as much as product",
 "body": [
  "Many engineers and founders believe that a great product will sell itself. Thiel says this is false. Distribution, meaning how you get your product to customers, is just as important as the product.",
  "Different products need different distribution methods. Expensive products sold to big companies may need personal sales teams. Cheap products for millions of consumers need marketing, partnerships or viral growth. The middle ground, where products are too expensive for viral spread but too cheap for personal sales, is often the hardest.",
  "Thiel notes that sales often happen behind the scenes. Advertising, public relations and good salespeople are all forms of selling, even if they do not look like it. People who dislike sales still need to understand how it works.",
  "In India, many start-ups learned that building a great app was only half the work. Reaching customers in smaller towns, building trust and offering local language support were essential parts of distribution.",
  "A company with a good product and great distribution can beat a company with a better product and poor distribution."
 ],
 "takeaway": "A great product does not sell itself. Plan how you will reach customers as carefully as you design the product.",
 "action": "Write down exactly how your first 100 customers will hear about you, and what it will cost to reach each one."},
{"title": "Aim to be the last mover, not the first",
 "body": [
  "Many people believe that being the first to enter a market is a big advantage. Thiel disagrees. Being first is only useful if you can hold your position. What really matters, he says, is being the last mover: making the last great improvement in a market and then enjoying years of strong profits.",
  "He compares this to chess, where a famous champion advised studying the endgame first. In business, too, you should think about how your company will look in ten or twenty years, not just how it will start. A company's value today depends on the cash it will generate far into the future.",
  "This is why many technology companies that look unprofitable in their early years can still be very valuable. Investors are betting that their position will be durable and that most of their profits will come much later. Companies whose advantage is likely to disappear quickly are worth much less, even if they are profitable today.",
  "For Indian founders, this means asking not only whether a product can win customers now, but whether it can keep them as competitors arrive. Being first into quick commerce, ride-hailing or online education did not guarantee lasting success. Durable advantages did.",
  "Thinking like a last mover shifts attention from rushing to launch towards building something that will still matter in a decade."
 ],
 "takeaway": "Being first matters less than being last: build an advantage that lasts for decades, because most value comes far in the future.",
 "action": "Imagine your business ten years from now. Write down what would stop a new competitor from taking your customers."},
{"title": "Seven questions every business must answer",
 "body": [
  "Thiel ends with seven questions that every business should answer. The engineering question: can you create a breakthrough technology rather than an incremental improvement? The timing question: is now the right time to start this business?",
  "The monopoly question: are you starting with a big share of a small market? The people question: do you have the right team? The distribution question: do you have a way to not just create but deliver your product?",
  "The durability question: will your market position be defensible ten and twenty years into the future? The secret question: have you identified a unique opportunity that others do not see?",
  "Thiel admits that few companies can answer all seven perfectly. But the more questions a business can answer well, the more likely it is to succeed. Weak answers to several questions are warning signs.",
  "These questions are useful for founders, investors and even employees deciding which company to join."
 ],
 "takeaway": "Test any business with seven questions: technology, timing, monopoly, people, distribution, durability and secret.",
 "action": "Answer the seven questions for your idea or employer in one line each. Mark the weakest answer."}
],
"closing": "Zero to One encourages us to create new things instead of copying, to avoid crowded competition, to start small and dominate a niche, and to plan the future with definite optimism. It reminds us that a few bets drive most results, that secrets are still waiting to be discovered, and that foundations, culture and distribution matter as much as the product itself. Thiel's views are strong and sometimes controversial, but they push readers to think more boldly. If these ideas helped you, the full book offers many more stories and arguments. It is well worth reading in full.",
"quiz": [
 {"q": "What does 'going from zero to one' mean?", "options": ["Copying a successful idea", "Creating something truly new", "Expanding to new cities", "Cutting costs"], "answer": 1},
 {"q": "Why does Thiel say 'competition is for losers'?", "options": ["Competitors are always weak", "Intense competition drives profits towards zero", "Competition is illegal", "Customers dislike choice"], "answer": 1},
 {"q": "What does the power law suggest?", "options": ["All investments perform equally", "A few bets produce most of the results", "Diversify as widely as possible", "Small companies always fail"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
