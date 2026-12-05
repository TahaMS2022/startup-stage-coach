# Launch Stage

## Contents
- Goal and exit criteria
- Failure modes
- Exercises
- Stage output

## Goal and exit criteria

If the MVP stage proved the product deserves to exist, the Launch stage proves the **business** deserves to grow. Turn early traction into a repeatable, sustainable growth engine while hardening the infrastructure and building a company around the product. A founder who still holds every thread becomes the bottleneck; the aim is not to disappear but to build systems that free attention for decisions only a founder can make.

**Exit has three elements:**
1. **Growth is repeatable and channel-driven.** Users are acquired predictably through specific channels, and the founder knows and can defend CAC, LTV and payback period.
2. **The product handles production workloads.** Infrastructure is hardened, security and compliance are in order, reliability holds under real conditions (not only tested ones).
3. **Operations run without founder bottlenecks.** Processes and automation exist; the founder no longer personally handles support, triage, sprint planning or reporting.

## Failure modes

| Trap | What it looks like | Countermeasure |
|---|---|---|
| **Technical debt comes due** | Production traffic and new features expose MVP shortcuts; each fix costs more the longer it waits. | Architectural audit, targeted refactoring, much better test coverage, and documented decisions. |
| **Founder becomes the bottleneck** | Decisions that should take an hour take a week; support piles up because only the founder knows the answer; tasks happen only when the founder remembers. | Audit everything the founder personally handles; systematize, delegate or keep. |
| **Security and compliance no longer deferrable** | Real users, real data, possible enterprise contracts; what was theoretical is now exposure. | Systematic review before production scale; treat findings as required remediation, not suggestions. |
| **Expansion before readiness** | New markets or funding look like growth but introduce new behaviors, compliance and payment needs, blur the data, and neglect the original base. | Do not expand until the original segment is understood and served; change one variable at a time. |

## Exercises

### 1. Remediate technical debt
- Have the coding agent audit the MVP codebase and produce a prioritized list of structural weaknesses, test-coverage gaps and refactoring candidates.
- Triage and sequence the work across sprints: fix before the next release, handle in parallel with features, can wait, acceptable ongoing debt for this stage.
- Document the MVP-era architectural decisions that lived only in the founder's head, in the project context file, so every future session starts from a shared understanding.

### 2. Build the systems that replace founder attention
1. **Inventory** every recurring task, every decision that lands on the founder's desk, and every workflow that happens only because the founder remembers. Use the bottleneck map in [templates.md](templates.md).
2. **Classify** each item: automate fully / needs a human but not the founder / genuinely needs founder judgment.
3. **Design the automation candidates:** trigger, decision rules, output, destination.
4. **Implement** with an agent that can connect to the tools the company runs on, on a schedule.

### 3. Make security and compliance a product workstream
- Run a code-level review oriented to the frameworks the target market requires (for example SOC 2, GDPR, HIPAA). This surfaces vulnerabilities and compliance gaps.
- Prioritize remediation and design the controls, audit logging and access management enterprise buyers ask for before signing.
- Build compliance into the development cycle; documentation must be maintained continuously, not produced once.
- Prepare for an independent security assessment when approaching enterprise or international customers.
- Always state that AI scans aid but do not substitute for qualified compliance review.

### 4. Stand up lightweight product-management processes
Design a minimal operating system that runs without the founder triggering it:
- sprint cadence;
- the minimum content a spec needs before a coding agent touches a feature;
- a bug-triage decision tree and routing;
- a weekly metrics brief drawn from real data sources and who receives it.

Then have an agent run the recurring parts: scheduling, routing, report compilation, and the feedback loop that keeps user signals flowing into product decisions.

### 5. Prove unit economics
Compute CAC, LTV and payback by channel from real data; flag channels that depend on the founder personally. Ask for the skeptic's reading of the numbers before declaring growth repeatable.

## Stage output

Deliver: a prioritized remediation plan, the founder-load inventory with a classification and automation designs, a security and compliance gap list with sequence, the product-management operating system, and a channel-level unit-economics table. Conclude with a verdict on each of the three exit criteria.
