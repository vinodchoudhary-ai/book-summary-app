import json, sys
book = {
"buyUrl": "https://www.amazon.in/s?k=Influence+Robert+Cialdini",
"intro": "Influence: The Psychology of Persuasion by Robert Cialdini is one of the best-known books on why people say yes. Cialdini, a psychology professor, spent years studying research and even went undercover in sales jobs, charities and advertising agencies to see how professionals persuade people. He found that most persuasion relies on a small number of mental shortcuts that usually help us decide quickly, but can be used against us. He calls these the principles of influence: reciprocity, commitment and consistency, social proof, liking, authority, scarcity and, in later editions, unity. This summary explains each principle in simple words with Indian examples, from free samples in malls to 'limited stock' messages online. The goal is twofold: to help you persuade others honestly and to protect yourself from people who use these principles to manipulate you.",
"ideas": [
{"title": "Mental shortcuts make us easy to persuade",
 "body": [
  "Cialdini begins by explaining that we live in a complex world with too much information to analyse every decision carefully. So our minds rely on shortcuts. If something is expensive, we assume it is good. If an expert says it, we assume it is true. If many people do it, we assume it is right.",
  "Most of the time, these shortcuts work well and save effort. But they can be triggered automatically, almost like a switch. Cialdini uses the example of a mother turkey that cares for any object making the right chirping sound, even a toy predator. The sound triggers the behaviour, without deeper checking.",
  "Humans are more complex, but we also respond to triggers. A simple word like 'because' can make people more likely to agree to a request, even when the reason given is weak. In one experiment, people waiting to use a photocopier were more likely to let someone go first when the request included a reason, even an empty one like 'because I need to make copies'.",
  "Professionals who understand these triggers can use them to influence us. Salespeople, advertisers, fundraisers and even scammers rely on them. Knowing the principles helps you notice when they are being used.",
  "The book is not about avoiding all shortcuts, which would be impossible. It is about recognising when someone is exploiting them unfairly, so you can pause and think."
 ],
 "takeaway": "We rely on automatic mental shortcuts to decide quickly, and persuaders can trigger them. Awareness is the first defence.",
 "action": "For one day, notice every time you agree to something quickly. Ask what shortcut made you say yes."},
{"title": "Reciprocity: we feel we must return favours",
 "body": [
  "The rule of reciprocity says we should repay what others give us. It is found in every culture and helps societies function. In India, exchanging sweets during festivals, returning gifts at weddings and helping neighbours who helped us are all part of this rule.",
  "Persuaders use reciprocity by giving something first, such as a free sample, a small gift or a favour, so that we feel obliged to give something back, often a purchase or a donation. Free samples of food in supermarkets or free trials of apps work partly because of this feeling.",
  "Cialdini notes that the feeling of obligation can be stronger than the size of the gift. A small, uninvited favour can lead to a much larger return. This is why some sellers offer a free cup of tea or a small gift before showing expensive products.",
  "A related tactic is the rejection-then-retreat method. Someone first makes a large request that you refuse, then a smaller one. The smaller request feels like a concession, and you feel you should concede too, so you agree.",
  "To protect yourself, Cialdini suggests accepting genuine favours gracefully, but recognising sales tricks for what they are. If a gift is really a sales tool, you do not owe a purchase in return. Accept the sample, enjoy it, and judge the product on its own merits."
 ],
 "takeaway": "We feel strongly obliged to return favours, even small or uninvited ones. Recognise gifts used as sales tools.",
 "action": "Next time you get a free sample or favour from a seller, remind yourself: this is marketing, and I owe nothing."},
{"title": "Commitment and consistency: we stick with what we said",
 "body": [
  "People have a strong desire to appear consistent with what they have already said or done. Once we make a commitment, especially a public or written one, we tend to act in ways that support it.",
  "Salespeople use this with the foot-in-the-door technique. They first ask for a small commitment, such as filling a short survey or agreeing that saving money is important. Later, they ask for a larger commitment that seems consistent with the first.",
  "Another tactic is the lowball. A seller offers an attractive deal, gets your agreement, then changes the terms. Many people still go ahead, because they have already committed in their minds and found new reasons to like the decision.",
  "Commitment can also be used for good. Writing down goals, telling friends about your plans or signing a pledge increases the chances that you will follow through. Many fitness and savings programmes use this principle.",
  "Cialdini suggests listening to the feeling in your stomach when you sense you are being trapped by an earlier commitment. Ask yourself: knowing what I know now, would I make the same choice? If not, it is fine to change your mind."
 ],
 "takeaway": "We tend to act consistently with past commitments, which persuaders exploit with small first requests. Re-check decisions with fresh eyes.",
 "action": "Write down one personal goal and share it with a friend, using consistency to help you follow through."},
{"title": "Social proof: we follow the crowd",
 "body": [
  "When we are unsure what to do, we look at what others are doing. This is called social proof. If many people buy a product, eat at a restaurant or invest in a stock, we assume it must be good.",
  "Online reviews, ratings, 'bestseller' labels and messages like 'thousands of customers bought this' are all forms of social proof. A crowded restaurant attracts more customers, while an empty one feels risky, even if the food is excellent.",
  "Social proof is strongest when we are uncertain and when the people we see are similar to us. That is why testimonials from people like us are so persuasive.",
  "It can lead to dangerous situations. In investing, social proof can create bubbles, as people buy because everyone else is buying. In emergencies, people may fail to help because they see others doing nothing and assume nothing is wrong.",
  "To protect yourself, check whether the social proof is real and relevant. Fake reviews and staged crowds exist. And even real popularity does not guarantee that something is right for you."
 ],
 "takeaway": "When unsure, we copy others, especially people like us. Check whether the crowd is real and relevant before following it.",
 "action": "Before buying something because of good reviews, read the most negative reviews too and check whether they are recent."},
{"title": "Liking: we say yes to people we like",
 "body": [
  "We are more likely to agree to requests from people we know and like. Cialdini explains that several factors increase liking: physical attractiveness, similarity, compliments, familiarity and association with good things.",
  "Similarity is powerful. Salespeople may mention that they come from the same city, support the same cricket team or have similar hobbies. These small connections create a feeling of friendship that makes us more open to their offers.",
  "Compliments also work, even when we suspect they are not fully sincere. And familiarity grows through repeated contact, which is why brands advertise so often.",
  "Companies use celebrities and attractive models to create positive associations with their products. We transfer our liking for the celebrity to the product, even when the celebrity knows nothing about it.",
  "Cialdini's defence is simple. If you notice that you like a salesperson more than you would expect after a short meeting, separate the person from the deal. Ask yourself whether you would buy the product from someone you did not like."
 ],
 "takeaway": "We say yes more easily to people we like, and liking can be manufactured. Separate the person from the offer.",
 "action": "In your next big purchase, ask: would I still buy this if a stranger I did not like were selling it?"},
{"title": "Authority: we obey experts and symbols",
 "body": [
  "We are trained from childhood to respect authority: parents, teachers, doctors, officials. Usually, this is sensible, because experts often know more. But Cialdini shows that we also respond to mere symbols of authority, such as titles, uniforms and expensive clothes.",
  "He describes famous experiments in which ordinary people followed instructions from a person in authority even when those instructions seemed to cause harm. The power of authority can override personal judgement.",
  "Advertisers use authority by showing actors dressed as doctors or scientists. Scammers pretend to be bank officials, police officers or tax officers to pressure people into sharing information or sending money.",
  "Cialdini suggests two questions to protect yourself. First, is this person truly an expert in this area? Second, how honest are they likely to be here, given what they stand to gain?",
  "In India, many fraud cases involve callers pretending to be from banks, telecom companies or government agencies. Pausing to verify their identity through official channels is the best defence."
 ],
 "takeaway": "We tend to obey authority and its symbols. Ask whether the person is a real expert and whether they have reason to mislead you.",
 "action": "If anyone claiming authority asks for money or personal details, hang up and contact the organisation through its official number."},
{"title": "Scarcity: we want what is rare",
 "body": [
  "Things seem more valuable when they are scarce or becoming less available. Phrases like 'limited stock', 'offer ends today' and 'only two left' push us to act quickly without careful thought.",
  "Scarcity works partly because we hate losing opportunities. The fear of missing out is strong. Online sales, flash deals and countdown timers all use this principle.",
  "Cialdini also notes that information that is restricted or banned feels more valuable. When something is forbidden, we often want it more.",
  "Scarcity is especially powerful when the item has recently become scarce and when others are competing for it. Auctions and bidding wars can push prices far above what people originally planned to pay.",
  "To protect yourself, notice the rush of excitement scarcity creates and use it as a signal to slow down. Ask whether you want the item for its real use, or simply because it seems rare. Remember that scarce things do not taste or work any better."
 ],
 "takeaway": "Scarcity and deadlines push us to act fast. Use that feeling of urgency as a signal to slow down and think.",
 "action": "Next time you see 'limited offer' or a countdown timer, wait at least one hour before buying."},
{"title": "Unity: we favour people like 'us'",
 "body": [
  "In later editions, Cialdini added a seventh principle called unity. It is about shared identity: we are more easily influenced by people we see as part of our group, such as family, community, region, religion, school or profession.",
  "Unity goes beyond liking or similarity. It is about feeling 'we' rather than 'they'. Marketers use this by speaking to a shared identity, such as 'for proud Indians' or 'by moms, for moms'.",
  "Shared experiences can create unity. People who have studied together, worked on difficult projects together or celebrated festivals together often feel a strong bond.",
  "Unity can be used positively, such as building team spirit or community projects. But it can also be exploited, for example by scams that target people within a community by using trusted members to spread fake investment schemes.",
  "Protecting yourself means still checking facts, even when the person asking belongs to your group. Shared identity is not proof of a good deal. Real friends and relatives will understand if you take time to check."
 ],
 "takeaway": "We trust and follow people who share our identity. Shared identity can build teams, but it should never replace checking facts.",
 "action": "If someone from your community offers an investment, verify it independently just as you would with a stranger."},
{"title": "The contrast principle shapes what we notice",
 "body": [
  "Before the main principles, Cialdini describes a simple effect of perception called contrast. When two things are presented one after the other, the second seems more different from the first than it really is. Lift a heavy box, then a light one, and the light one feels even lighter.",
  "Salespeople use contrast all the time. A clothing shop shows you the expensive suit first, then the shirt. After the suit's price, the shirt seems cheap, even if it is not. A property broker may show a couple of poor flats before the one he really wants to sell, so it looks wonderful by comparison.",
  "Online stores do the same when they show a high original price crossed out next to a sale price. Car dealers add accessories after the car price is agreed, because a few thousand rupees seems small next to the big number you just accepted.",
  "Contrast also affects personal choices. After a week of very bad news, a merely average job offer can feel excellent. After seeing friends' holiday photos, an ordinary weekend can feel disappointing. The comparison shapes the feeling more than the thing itself.",
  "The defence is to judge each item on its own. Before seeing any options, decide what you need and what you are willing to pay. Then compare offers against that standard, not against whatever was shown first."
 ],
 "takeaway": "What we see first changes how we judge what comes next. Decide your standard before you look at options.",
 "action": "Before your next shopping trip, write the maximum price you will pay for each item, and stick to it regardless of what you see first."},
{"title": "Why these shortcuts matter more in a fast digital world",
 "body": [
  "Cialdini argues that as life becomes faster and more crowded with information, we rely on mental shortcuts even more. When we scroll through hundreds of posts, offers and messages each day, we cannot think deeply about each one. We respond to quick signals instead.",
  "This makes digital life a perfect playground for persuasion. Star ratings, follower counts, blue ticks, countdown timers, 'people near you bought this' messages and influencer endorsements all trigger the principles in a single glance.",
  "Scammers know this too. Fake investment groups on messaging apps show screenshots of profits, use people posing as experts, create urgency with 'last few seats' and build a sense of belonging to an exclusive community. Several principles are stacked together to overwhelm careful thinking.",
  "The answer is not to avoid technology but to create small moments of friction for important decisions. Turning off one-click payments, waiting a day before large purchases and checking claims on official websites all slow down the automatic response.",
  "Cialdini also notes that shortcuts deserve respect when the signal is honest. The problem is not the shortcut itself, but people who fake the signals. Supporting honest sellers and reporting fake ones helps keep the shortcuts useful for everyone."
 ],
 "takeaway": "Fast digital life increases our reliance on shortcuts, and scams stack several principles together. Add friction to important decisions.",
 "action": "Turn off one-click or saved-card payments on one shopping app, so every purchase needs a moment of thought."},
{"title": "Use influence ethically",
 "body": [
  "Cialdini does not say influence is bad. Everyone needs to persuade others sometimes: a manager encouraging a team, a parent guiding a child, a business explaining its product. The question is whether persuasion is honest.",
  "Ethical influence uses principles truthfully. If your product really is popular, sharing genuine reviews is fair social proof. If you are a real expert, showing your qualifications is fair authority. If stock is truly limited, saying so is fair scarcity.",
  "Unethical influence fakes these signals: fake reviews, false credentials, invented deadlines. It may work in the short term but damages trust, reputation and relationships in the long term.",
  "For businesses, building trust is a long-term asset. Customers who feel tricked rarely return and often warn others. Customers who feel respected become loyal.",
  "Cialdini encourages readers to use influence to help people make decisions that are good for them, and to call out unfair tactics when they see them."
 ],
 "takeaway": "Influence is ethical when the signals are true. Faking popularity, authority or scarcity destroys trust over time.",
 "action": "Review one message you use to persuade others, such as a sales pitch or request, and check that every claim is true."},
{"title": "Build your personal defence plan",
 "body": [
  "The final lesson is to develop a personal defence against unfair influence. You cannot analyse every decision deeply, but you can learn to recognise situations where you are being pushed.",
  "Signs include feeling rushed, feeling obliged after a gift, being reminded of an earlier commitment, seeing claims that everyone is doing it, hearing excessive flattery, meeting someone with sudden authority, or being told the offer is about to disappear.",
  "When you notice these signs, pause. Take time, ask questions and, if possible, discuss the decision with someone you trust. Delay is one of the most effective defences against manipulation. Honest offers usually survive a day of thinking; pressure tactics rarely do.",
  "It also helps to set personal rules in advance. For example: I never make purchases above a certain amount on the same day. I never share OTPs or passwords on calls. I always check reviews from multiple sources.",
  "These simple rules protect you because they work automatically, just like the shortcuts persuaders use."
 ],
 "takeaway": "Recognise the warning signs of manipulation, pause when you feel pushed, and set simple personal rules in advance.",
 "action": "Write three personal rules to protect yourself from pressure tactics and keep them in your phone notes."}
],
"closing": "Influence explains the psychological shortcuts that lead us to say yes: reciprocity, commitment and consistency, social proof, liking, authority, scarcity and unity. These principles help us make quick decisions in a busy world, but they can also be used against us. Understanding them helps you persuade honestly and protect yourself from manipulation, scams and pressure sales. Pause when you feel rushed, check the facts behind the signals and set personal rules in advance. If these ideas helped you, the full book is full of memorable experiments and stories. It is well worth reading in full.",
"quiz": [
 {"q": "Which principle explains why free samples make us more likely to buy?", "options": ["Authority", "Reciprocity", "Scarcity", "Liking"], "answer": 1},
 {"q": "What is a good defence when you see a 'limited time offer'?", "options": ["Buy immediately", "Slow down and wait before deciding", "Share it with friends", "Buy two"], "answer": 1},
 {"q": "What does the principle of social proof say?", "options": ["We obey experts", "When unsure, we follow what others are doing", "We like rare things", "We return favours"], "answer": 1}
]
}
json.dump(book, open(sys.argv[1], "w"), indent=1, ensure_ascii=False)
words = " ".join([book["intro"], book["closing"]] + [" ".join([i["title"], *i["body"], i["takeaway"], i["action"]]) for i in book["ideas"]]).split()
print(len(words), "words")
