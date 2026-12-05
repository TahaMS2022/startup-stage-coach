# MVP Stage

## Contents
- Goal and exit criteria
- Failure modes
- Exercises
- Product-market-fit tests
- Pivot diagnostic
- Stage output

## Goal and exit criteria

The MVP stage is still evidence-gathering, now about the **solution**: does a specific, identifiable group find it valuable enough to use, return to, pay for or tell others about? Build the smallest, most focused version that puts a real solution in front of real users.

Two secondary goals:
- Move fast **without** accruing technical debt that compounds once real users arrive.
- Invest in **persistent context** from day one (specs, architecture decisions, a project context file such as `CLAUDE.md`) so AI sessions do not drift or re-derive foundations every time.

**Exit = genuine evidence of product-market fit:** a specific group returns (retention), pays (revenue) or refers (referral). No single data point confirms it; the pattern must hold across several iteration cycles.

## Failure modes

| Trap | What it looks like | Countermeasure |
|---|---|---|
| **Agentic technical debt** | Each AI session re-decides foundations; the codebase has no coherent mental model. Ordinary debt accrues gradually; this kind compounds. | Written architecture and constraints the AI reads every session; session log of decisions. |
| **False product-market fit** | Early numbers driven by friends, portfolio-company buyers or a one-off launch spike. | Define metrics and false positives before launch; check weeks 6 and 12, not week 1. |
| **Zero-friction scope creep** | Every feature is cheap, so each addition is defensible and the product sprawls. | Written scope: what it does, what it deliberately does not, and the user evidence needed to add something. |
| **Insecure by inexperience** | AI writes code that works, not code that is secure; vulnerabilities are invisible until exploited. | Security review before any user touches it. |

## Exercises

### 1. Define architecture before building
Before any production code, describe to the AI: the core problem, the users, and realistic scale over the next six months. Ask it to define architectural principles, dependencies to avoid given constraints, and the trade-offs being consciously accepted. Save the result as the project context file(s). This is the first artifact of the build. Skeleton in [templates.md](templates.md).

### 2. Write and enforce the scope document
What the MVP does, what it deliberately does not do, and **amendment criteria**: the specific user evidence that justifies adding a feature. When a new idea appears, test whether it is real user signal or founder enthusiasm dressed as product thinking. The decision moves from "should we build this?" to "have enough users told us they cannot get value without it?"

### 3. Run disciplined build sessions
Start every session by re-reading the scope document and the project context file; end every session by updating the context file with decisions made and assumptions introduced. Use a simple session template: context file, the specific task, constraints. Treat sessions as executing decisions already made, not as chances to slip in new ones. Goal: a codebase the founder can explain, not just one that runs. About five minutes of documentation per session is cheap insurance against drift.

### 4. Security review before real users
Brief the AI to review: authentication and session handling, data exposure in API responses, input validation and injection risks, and dependencies with known vulnerabilities. Treat each finding seriously and decide whether it needs a fix, with human review for anything touching authentication, secrets or data handling. Say plainly that an AI review is a useful first pass, not a substitute for security tooling or, at higher stakes, a human reviewer. Check current availability of any dedicated security-scanning product before building it into the workflow.

### 5. Set the measurement framework before the first user
Founders who start tracking after launch tend to choose metrics that show what is working rather than what is not. Before release, fix: retention benchmarks, activation criteria, Day 7 and Day 30 targets. Define **false positives** for this product (signups without activation, revenue without retention, enthusiasm without repeat use). When data arrives, ask the AI to make the skeptic's case against the traction. Template in [templates.md](templates.md).

### 6. Run the feedback loop
Operational work (user lists, outreach, scheduling sessions, bug-report intake, weekly synthesis) can be delegated to an agent. Keep a human in the loop for interpreting feedback: "this is great but I wish it also…" requires judgment on whether it is a core need or nice-to-have, specific to one customer or a segment, or a symptom of something upstream such as onboarding. The founder reads the weekly synthesis first; AI then looks for what was overlooked.

## Product-market-fit tests

- **Sean Ellis test:** ask active users how they would feel if they could no longer use the product. More than 40% answering "very disappointed" is a meaningful indicator.
- **Effort test:** before PMF, retention needs constant intervention (outreach, incentives, personal follow-up, heroic founder energy). After PMF the product starts pulling users on its own. A shift from pushing to pulling is one of the clearest signals.
- **Pattern test:** the signal has to hold across multiple iteration cycles.

Always pair the result with the adversarial question: what would a skeptic say about these numbers?

## Pivot diagnostic

Not reaching PMF is the system working, not failure: the stage exists to surface this before over-investing. After three or more iteration cycles without meaningful movement toward benchmarks, give the AI the retention data, the user feedback and the original problem hypothesis, then ask:
1. Is there a segment responding differently from the rest?
2. Is the gap between designed value and experienced value a positioning problem or a product problem?
3. What would have to be true for the current product to find PMF, and is that realistic given the data?

Options: adjust (segment, value proposition, onboarding, messaging), pivot, or return to the Idea stage.

## Stage output

Deliver: project context file, scope document with amendment criteria, security-review findings with decisions, a metrics plan with false-positive definitions, a PMF evidence summary with the skeptic's case, and a keep-iterating / adjust / pivot recommendation.
