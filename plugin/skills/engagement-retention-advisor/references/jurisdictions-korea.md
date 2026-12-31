# Jurisdictions — Korea

Read for a product that ships in Korea whenever a T1/T2 candidate appears; read `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/jurisdictions.md` as well for a store or rating claim, another market, or an unstated market. The tier procedure is in `${CLAUDE_SKILL_DIR}/../engagement-retention-advisor/references/ethics-tiers.md`.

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

## Opening a Korean statute

`law.go.kr/법령/…` pages come back empty to a fetch tool. This form returns the article in its current text, with the date of the version:

- **Act:** `https://www.law.go.kr/lsLinkProc.do?lsNm=<name of the Act>&joNo=<article>&lsClsCd=L&mode=10`
- **Decree (시행령):** `https://www.law.go.kr/lsLinkProc.do?lsNm=<name of the Act> 시행령&chrClsCd=010202&joNo=<article>&mode=2`
- `<article>` is six digits, four for the article and two for its branch: 제50조 is `005000`, 제50조의9 is `005009`.
- **An annex (별표) does not open by address.** Search its number with the decree's name: a result `law.go.kr/LSW/flDownload.do?flSeq=…` is the official text and opens. A ministry's or regulator's guide often reprints it.
- The date in the header is that of the version in force. An article inserted later can have its own date: read the note at its end and the 부칙. An amendment that is promulgated and not yet in force does not show here: search the Act's name with 개정 and 시행 예정.

## Which mechanic meets which rule

| The design has | Read | What it governs |
|---|---|---|
| Paid random items: odds, pity, rate-up, bundles, upgrade or merge chances, a change of any of them | 게임산업진흥에 관한 법률 §33(2) · 시행령 §19의2, 별표 3의2 | Which odds are shown, on which game screen, on the website and in advertising; notice before a change; which small companies are exempt |
| The same, when the odds shown were wrong or missing | 게임산업진흥에 관한 법률 §33의2, §38(9), §45(11) · 전자상거래 등에서의 소비자보호에 관한 법률 §21 | Damages and who has to prove what; the corrective order and the penalty for ignoring it; deceiving buyers |
| An online game on PC or console: long sessions, sign-up, minors | 게임산업진흥에 관한 법률 §12의3 · 시행령 §8의3 | Which devices and companies are covered (read this first); on-screen play time, the warning's words and interval; a guardian's consent; play-time selection |
| Releasing a game, or changing its content after it was rated | 게임산업진흥에 관한 법률 §21 | The age rating before release; reporting a change |
| Prizes, cash-like rewards, exchange | 게임산업진흥에 관한 법률 §28, §32(1)7 | What an operator may not offer; cashing out or buying back game results |
| A company with no address in Korea | 게임산업진흥에 관한 법률 §31의2 | When a domestic agent is required |
| Subscription, free trial, price rise, paywall, offer pop-up, cancelling, asking again after a no | 전자상거래 등에서의 소비자보호에 관한 법률 §13, §17, §21의2 · 시행령 §20의2, §27의2 · the KFTC's 소비자보호지침 | Six dark-pattern types, consent before a paid conversion, repeated asking after a no and the opt-out that must come with it, withdrawal and refund |
| Push, SMS, 카카오톡: coupons, events, offers, expiry alerts | 정보통신망 이용촉진 및 정보보호 등에 관한 법률 §50 · 시행령 §61–§62의3, 별표 6 · KISA's 불법스팸 방지를 위한 정보통신망법 안내서, latest edition: https://www.kisa.or.kr/post/fileDownload?menuSeq=2060301&postSeq=19&attachSeq=1&lang_type=KO | What counts as advertising; consent; a second consent for the night hours; the label and the opt-out; confirming consent again |
| What such a push can cost | 정보통신망 이용촉진 및 정보보호 등에 관한 법률 §50의9, §74, §76, §77 · 시행령 별표 6의3, 별표 9 | Fine, surcharge, criminal penalty, and whether two of them can fall on one act |
| An AI character; readings, images or text made by a model | 인공지능 발전과 신뢰 기반 조성 등에 관한 기본법 §31, §43 · 시행령 §23 · for under-14s 정보통신망법 §44의8 | Telling users before use; labelling output; how, and when it is not needed; which breach is fined at once and which only after an order |
| Birth data, health, worries, faith; under-14s; automated decisions about a person | 개인정보 보호법 §22의2, §23, §37의2 · 시행령 §18 | A guardian's consent, the closed list of sensitive data, the right to refuse or to an explanation |

## What people get wrong

- **"The law allows one push a day."** 정보통신망법 §50 governs consent, hour, label and opt-out, and sets no number of messages. A daily cap is a recommendation. Giving it as §50 is the worst error this file can cause.
- **"It only reminds them of what they already have."** KISA's guide reads a notice about coupons or points given without the user asking, their expiry included, as advertising; a notice that points earned on a paid purchase expire can count as information. Check the current edition.
- **"They allowed notifications on the phone."** That permission is not consent to advertising.
- **"Add up the fine and the surcharge."** 과태료 and 과징금 are different sanctions; read §77 before naming a total.
- **"The average rate is 2%."** Odds that change with pulls and a guaranteed pull are shown as they work; a rate that is zero until a certain pull is shown as zero until then.
- **"Every online game shows the hourly notice."** The decree names the devices and exempts smaller companies; games on a phone's operating system were outside it when this was written.
- **"Children may not play after midnight."** The 셧다운제 was repealed. There is no "Prevent Game Addiction Act". The game regulator is the 게임물관리위원회 (GRAC).
- **"Complete gacha is banned."** Only if a bill on it has passed since: look up its state. Steering collections toward a certain route is a recommendation until then.
- **§33의2** is neither a right to see documents nor an automatic threefold award.
- **"A birth date is sensitive data."** By itself it is not; a log saying that somebody asked about an illness, their sex life or their faith can be. Keeping the category of a question and dropping its text is a recommendation.
