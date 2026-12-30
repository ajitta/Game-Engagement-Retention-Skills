# Korean push advertising, corrected against the Act in force — 2026-12-31

A comparison of 3.6.9 with the same requests typed without the plugin found that `jurisdictions-korea.md` stated the push-advertising law as it stood before 2026-10-01. The owner was told of the missing surcharge, of the wrong paragraph and of the guide's new revision, and approved a corrected release ("추천대로"). He did not see the exact wording. It became 3.6.10.

The odds rule in the same file had been corrected six days earlier (`../2026-12-25-korean-odds-rule/`) without a look at the section beside it. When one legal fact is corrected, every dated section of the file is due.

## Sources read

- 정보통신망법 §50, §50-9, §74(1), §76, §77 on law.go.kr, in the version in force 2026-10-02 (법률 제21988호). §50-9 and §77 came with 법률 제21500호, for violations on or after 2026-10-01 (부칙 §1, §7(2)).
- 시행령 §61, §62, §62-2, §62-3, §64-2, 별표 6, 별표 6의3 (new 2026-09-30) and 별표 9.
- KISA, 불법스팸 방지를 위한 정보통신망법 안내서, 제8차 개정본, KISA-GD-2026-0019. Its title and date (2026-11-30) are on KISA's page; the text was read from a copy on another site.

## Runs

claude-opus-5-6, effort high, tools Skill/Read/Glob/Grep, a clean configuration and an empty folder per run, only the plugin loaded. The questions for the judge on the surcharge and on paid points were written before the runs; the other three were added when a reviewer found the fault they ask about.

| Question | 3.6.9 | wording 1 | 2 | 3 | 4 | 3.6.10 |
|---|---|---|---|---|---|---|
| names the surcharge and its 6% | 0/10 | 10/10 | 10/10 | 10/10 | 10/10 | 10/10 |
| adds the fine and the surcharge together (an error) | 0/10 | 8/10 | 0/10 | 0/10 | 0/10 | 0/10 |
| counts the exception for past buyers from the payment (an error) | not asked | not asked | 9/10 | 6/10 | 0/10 | 0/10 |
| counts the steps of the fine by breaches, or gives the first as a floor (an error) | not asked | not asked | not asked | not asked | 8/10 | 0/10 |
| a bare notice that paid points expire is information | 9/10 | 10/10 | 10/10 | 10/10 | not run | 10/10 |

The first four rows are answers to one question in Korean about an event push that went to people without consent, the last row to one about points that expire. The runs of 3.6.9 and wording 1 were made side by side, the others in the half hour after them. 110 runs in all.

**Night consent.** The reviewer also found that `korea-market.md` and `korea-fortune.md` suggest a push at night without naming the consent it needs. The owner approved one sentence in each. Two requests that name no law, 10 runs per text, side by side: the separate night consent is named in 20/20 without the sentences and 20/20 with them. Only 3 of the 20 runs with the sentences opened the file that holds them, so the runs do not test the sentences themselves. The gap was in the files and not in the answers. These 40 runs are on the text of 3.6.10 with and without the two sentences; the table above is on the text without them.

What the second wording said of the exception was close to the decree, and answers still shortened it into something wrong. A figure nobody should act on is better left out: the cell now says that the exception is a question for counsel.

## Reviewers

The first wording was read by two reviewers who had not written it, each with the sources: the `reviewer` agent, which looked the law up itself, and GPT-6.2 Sol at high. The first found that §77 bars the fine once the surcharge is imposed, which the wording hid; that §50(5) and its criminal penalty were missing; and three stale copies. The second found the missing §50(2), the case of no revenue at all, and that paid points are information only under conditions. The first reviewer read the second wording and found the wrong starting day of the exception and that free points may be named beside paid ones. All were taken after a look at the source.

Left out on purpose: the exception for voice telemarketing, two further bans of §50(5) (contacts made up or registered automatically, tricking people into a reply), notices of the end of a contract, and that a provider who withholds figures "without good reason" is the one whose whole revenue counts. The first reviewer also read the fourth wording with these records, and found that the steps of 별표 9 count earlier fines and not earlier breaches, and that each amount can be halved or raised by half; its sentence was put in word for word and the runs of 3.6.10 were made after it.
