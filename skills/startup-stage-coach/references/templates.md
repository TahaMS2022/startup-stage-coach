# Templates

## Contents
- Evidence ledger
- Interview question audit
- Interview debrief
- Scope document
- Project context file skeleton
- Session log entry
- Metrics plan
- Skeptic's review of traction
- Founder bottleneck map

Fill these with the user's real information. Leave a field as "unknown" rather than inventing a value.

## Evidence ledger

```
Hypothesis: <who> experiences <problem> <how often/severely> because <cause>; today they <workaround>.

| # | Source (who/when) | What they said or did | Supports / Challenges / Neutral | Strength (stated / behavioral / paid) |
|---|-------------------|-----------------------|----------------------------------|----------------------------------------|

Tally: supports __ | challenges __ | neutral __
Asymmetry check: is the imbalance in the data, or in who I talked to and how I asked?
```

Strength ranking: something a person **paid or committed** for > something they **did** > something they **said they would do**.

## Interview question audit

For each draft question, mark any that are:
- **Leading** (the answer is implied)
- **Future-facing** ("would you…", "if we built…")
- **Too broad** ("tell me about your workflow")
- **Socially desirable** (an answer that flatters the interviewer is easiest)

Rewrite each flagged question to ask about a specific past event: "Tell me about the last time you <did the task>. What happened first? What did you do next? What did that cost you?" Then add a follow-up probe for the two or three moments most likely to produce a deflection.

## Interview debrief

```
Interviewee / role / segment:
Confirmed my hypothesis:
Challenged my hypothesis:
Surprised me:
Exact words used to describe the problem:
What they currently do about it (and what it costs):
Commitments made (intro, follow-up, pilot, payment):
```

Every five interviews, synthesize across debriefs into two lists: evidence for and against.

## Scope document

```
Product in one sentence:
Target user (specific):
Core interaction the product depends on:

In scope (does):
-
Out of scope (deliberately does NOT do):
-
Amendment criteria: a feature may be added only when
 - at least __ users from the target segment independently report they cannot get value without it, and
 - the evidence is recorded in the ledger (date, source).
Review date:
```

## Project context file skeleton

For a coding agent to read at the start of every session (for example `CLAUDE.md`).

```
# <Project name>

## What this is
<one paragraph: problem, users, 6-month scale expectation>

## Architecture principles
-

## Stack and conventions
-

## Dependencies to avoid (and why)
-

## Trade-offs consciously accepted at this stage
-

## Security rules
- Never commit secrets. Validate all external input. Ask before touching auth or data handling.

## Out of scope (see scope document)
-

## Decision log
(date, decision, reason, assumptions introduced)
```

## Session log entry

```
Date:
Task:
Built:
Decisions made and why:
Assumptions introduced:
Follow-ups / debt created:
```

## Metrics plan

Set before the first user arrives.

```
Activation = <the specific action that shows a user got value>
Retention targets: Day 7 __%   Day 30 __%
Revenue signal (if any):
Referral signal:

False positives for this product (what looks good but is not):
 - signups without activation
 - revenue without retention
 - enthusiasm without repeat use
 - <product-specific>

Sources of early users (flag non-representative ones: friends, portfolio intros, one-off press):
Review cadence:
```

## Skeptic's review of traction

Given the numbers, answer as a skeptical investor would:
1. Which users produced these numbers, and are they representative of the target segment?
2. What would these numbers look like at week 6 and week 12 without founder effort?
3. What is the alternative explanation for each positive signal?
4. What single result would change my mind?

## Founder bottleneck map

```
| Task / decision / approval | Frequency | Time cost | Only founder knows? | Class (automate / delegate / founder) | What happens if founder is away 1 week? | Fix |
|----------------------------|-----------|-----------|---------------------|---------------------------------------|------------------------------------------|-----|
```

For each "automate" row, specify: trigger, decision rules, output, destination, and who is alerted on exceptions.
