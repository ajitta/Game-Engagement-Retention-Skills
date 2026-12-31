# Jurisdictions

Read whenever a T1/T2 candidate appears, or when the user has not named a target market. Korean rules are in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/jurisdictions-korea.md`: read that file for a product that ships in Korea, this one for a store, rating or other-market claim, and both when the market is unstated or Korea is one of several. The tier procedure is in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/ethics-tiers.md`, the per-mechanic specs in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/domain-ethics/<domain>.md`.

<!-- RULE-ZERO -->
## Rule zero — the law is read when you answer, not here

**This file names the rules a mechanic meets and where their text stands. It holds no amount, no date in force and no court status, because those change. Written 2026-12-31.** What a rule asks for, of whom, from when and at what cost is read at its source while you answer.

1. **Open what the answer turns on.** For each rule that would change what the user ships, says or pays: open the text at the source named here, follow it to the decree, annex or policy page it refers to, and read who is covered, who is exempt and what a breach costs. Then search once for what changed: the instrument's name with "amendment", "penalty" or "enforcement" and the current year. Rules that touch the design without changing it are left as one question under Needs verification, not researched.
2. **Cite what you read.** The instrument's own name, the provision, the date of the version and the link, once. If only a law firm's note or a news report could be opened, say that it is one. In the answer a rule takes a line or two: what the user has to do, or may not do, and the source. Markets nobody named, penalties nobody asked about and the way you looked it up stay out.
3. **What you could not open, you did not check.** No web tool, or a page that will not load: name the rule and what it governs, say in the answer that today's text was not read, and give the link and the question to settle before shipping. A figure or date you remember is left out.
4. **The lists below are not complete.** A rule missing here is still law. When the mechanic or the market is not listed, or minors, AI characters, age checks in app stores or subscriptions are involved, search for the market with the mechanic: these change most.
5. **Three kinds, never mixed.** **Law** binds, through a regulator or a court. **Contract or rating** (store rules, PEGI) costs a rejection, a removal or an age label, never a fine. **Recommendation** is this plugin's own judgement, every tier and threshold in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/ethics-tiers.md` and `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/domain-ethics/<domain>.md` included. A regulator's guide says how the regulator reads the law and is not the law; an order or settlement binds the company it names. Passed, in force, suspended by a court and not yet enforced are four different states: say which one, as of today.
6. **Never widen a rule past what it governs.** A rule on consent, hour and labelling is not a rule on how often. A duty to disclose is not a ban. If the text does not name the thing you are about to limit, what you are writing is a recommendation.
<!-- /RULE-ZERO -->

## When a page will not open

California's `leginfo.legislature.ca.gov`, EUR-Lex and `classification.gov.au` often refuse a fetch tool or return an empty page. Search the section by its number: the result can carry the official text itself. Otherwise name the page that you did read.

## Stores and ratings

| The design has | Read | What it governs |
|---|---|---|
| Full-screen or rewarded ads | Google Play, Ads policy: https://support.google.com/googleplay/android-developer/answer/9857753 · Apple Review Guideline 2.5.18 | Where an ad may not appear, when it can be closed, what is exempt |
| The same, in an app whose target audience includes children, shown to them or to users of unknown age | Google Play, Families policy: https://support.google.com/googleplay/android-developer/answer/9893335 · Apple 1.3, 5.1.4 | Stricter limits, on rewarded and opt-in ads too |
| Paid random items, in-app currency, any digital sale | Google Play, Payments: https://support.google.com/googleplay/android-developer/answer/9858738 · Apple 3.1.1 | Odds before purchase and how close to it; bought currency that expires; which payment system |
| Subscriptions and trials | Google Play: https://support.google.com/googleplay/android-developer/answer/9900533 · Apple 3.1.2 | What is said before purchase, cancelling, refunds |
| Push used for offers | Apple 4.5.4 | Opt-in for marketing and a way out of it |
| Users' posts, chat, AI output | Apple 1.2 · Google Play: https://support.google.com/googleplay/android-developer/answer/9876937 and https://support.google.com/googleplay/android-developer/answer/13985936 | Filter, report, block |
| A fortune app; personal data sent to an AI model; health or mood data | Apple 4.3(b); 5.1.2(i); 5.1.3 | Whether a new fortune app is accepted at all; permission before data goes to another company's AI; limits on use for ads |
| Daily quests, streaks, timed offers, paid random items, open chat, in Europe | PEGI: https://pegi.info/what-do-the-labels-mean and its news pages | Which feature sets a minimum age, and whether games already on sale are rated again |

Apple's guidelines are one page: https://developer.apple.com/app-store/review/guidelines/ . PEGI is self-regulation, given force by law only where a country adopts it; Germany's USK is separate. Say "this sets a minimum age" or "this risks rejection", never "this is illegal".

## Markets

| Market | Read | What it governs |
|---|---|---|
| EU | Digital Services Act (Regulation 2022/2065) Art. 28 and the Commission's guidelines on minors | Streaks, autoplay, push and spending features on online platforms (services that spread users' content to the public) that minors can reach; small companies are exempt; the guidelines are voluntary, and used to judge Art. 28 |
| EU | AI Act (Regulation 2024/1689) Art. 50: https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-50 | Telling people that they are talking to an AI; marking what it made |
| EU | GDPR Arts. 8 and 9 · Consumer Rights Directive 2011/83 Art. 11a | Children's consent; health, belief and sex-life data in journals, readings and chats; a withdrawal button for online contracts |
| EU | Consumer law and the CPC network's principles on in-game currencies | Prices in real money, bundles that force a surplus, pressure on children; the principles do not bind |
| EU | Digital Fairness Act; the proposed rules on children online (EU KIDS Act) | Whether each is a proposal or law today |
| Brazil | Lei 15.211/2025 (ECA Digital), Art. 20 above all: https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2025/lei/L15211.htm | Paid random items where minors are likely to have access: a ban, not a duty to disclose |
| US, federal | COPPA; the FTC Act §5 through orders such as Cognosphere (HoYoverse), Epic Games, BetterHelp; ROSCA, 15 U.S.C. §8403; for mood and health apps 16 CFR Part 318 | Children's data; odds, currencies, purchase buttons, automatic renewals, health data and its breach. An order binds its company and shows what the FTC goes after |
| US, app-store age laws | California Civil Code §1798.500 ff. (Digital Age Assurance Act); Texas SB 2420; Utah, Louisiana, Alabama | What a developer must do with the store's age signal, and when a new way to pay needs a parent's consent again. Which are in force, suspended or not enforced changes by the month: check each |
| US, AI companions | California Business and Professions Code §22601 ff. (SB 243 as amended) and §21810 ff. (SB 1119); New York General Business Law Art. 47: https://www.nysenate.gov/legislation/laws/GBS/1700 , 1701 and 1702; Washington RCW 19.440; Oregon SB 1546; search for other states | Saying that it is not human and how often, crisis protocol, limits for minors. Some leave out game characters; New York's names no such exception |
| US, feeds and minors | California Health and Safety Code §27000 ff. (SB 976) and AB 1709; New York General Business Law Art. 45 | Feeds, autoplay and notifications for minors |
| UK | Digital Markets, Competition and Consumers Act 2024, Part 4 and Sch. 20: https://www.legislation.gov.uk/ukpga/2024/13/section/225 ; subscriptions, Part 4 Chapter 2: https://www.legislation.gov.uk/ukpga/2024/13/part/4/chapter/2 , read with its commencement order https://www.legislation.gov.uk/uksi/2026/1365/made and the detailed rules https://www.legislation.gov.uk/uksi/2026/1275/made (the Act's page can lag behind the order) | False urgency, hidden price; what a subscription must say, remind of and allow, and from when |
| UK | Online Safety Act 2023 with Ofcom's children's codes; the ICO's Children's code | Chat and users' content; nudges and defaults for children |
| Japan | 不当景品類及び不当表示防止法 and the 懸賞 notice, item 5 (カード合わせ): https://laws.e-gov.go.jp/api/2/law_data/337AC0000000134 (the Act), https://www.caa.go.jp/policies/policy/representation/fair_labeling/faq/card (the notice) | Complete gacha; odds or offers shown as better than they are |
| Japan | 資金決済に関する法律 · JOGA's guideline | Prepaid in-game currency; the guideline is an association's rule, not law |
| China | 未成年人网络保护条例 Arts. 42–47: https://www.gov.cn/zhengce/content/202310/content_6911288.htm · the NPPA's notices | Minors' play time, spending limits by age, real names |
| China, AI companions | 人工智能拟人化互动服务管理暂行办法: https://www.gov.cn/gongbao/2026/issue_12806/202606/content_7072472.html | Virtual partners and minors, notices, long use, leaving |
| Australia | The classification scheme's rules on paid chance items and simulated gambling · Social Media Minimum Age | The lowest age label such a game can get; which services the age limit leaves out |
| Australia, AI companions | eSafety's Age-Restricted Material Codes | Age checks for chatbots that can produce restricted material |

## What people get wrong

- **"US law requires odds."** No federal statute on loot boxes was known when this was written; an FTC order binds the company it names. A store's rule on odds binds by contract.
- **"Japan has a gacha law on rates."** The ban is on complete gacha and on misleading display. Rate rules come from the association.
- **"China banned random draws for minors and daily-login rewards."** That was a 2023 draft; it was taken off the regulator's site and not adopted when this was written.
- **"The EU bans streaks."** The guidelines ask online platforms to turn them off by default for minors, and they are voluntary.
- **"Under-16s may not play in Australia."** The social-media age limit leaves out services whose sole or primary purpose is online games; a social app with games in it is not left out.
- **"Apple switched it on, so the law applies."** A store's launch date and a law's date are two things.
- **A tier is not a legal category.** `T1`–`T4` are this plugin's; no answer carries one.
