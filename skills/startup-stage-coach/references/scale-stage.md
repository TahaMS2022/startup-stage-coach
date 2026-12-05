# Scale Stage

## Contents
- Goal and exit criteria
- Failure modes
- Exercises
- Stage output

## Goal and exit criteria

The founder's role shifts from builder to public-facing executive: investors, analysts, regulators, enterprise procurement and acquirers apply more pressure and more skepticism. The company must withstand external scrutiny of the product, governance, compliance posture, financial controls and strategic narrative, while keeping the lean, AI-centered structure. Growth must become **systematic**, supported by mature operations, and the product should build a defensible moat from accumulated depth: domain expertise, integration depth, and proprietary data and workflows.

**Exit is a threshold, not a single milestone:** the company is sustainable even though the founder is no longer running day-to-day operations. Typically one of: sustainable profitability without external capital, IPO-readiness, or acquisition. Each requires growth that is systematic and auditable, a moat that survives scrutiny, and an operationally mature organization. The test question: **if a well-funded incumbent copied the product today, would users stay?**

## Failure modes

| Trap | What it looks like | Countermeasure |
|---|---|---|
| **Delegating the operational layer** | Hand off too much too fast and critical decisions lose context only the founder had; hold on too long and the founder is the bottleneck. | Codify founder-only knowledge into documented, auditable, transferable systems; mature the systems, then trust them. |
| **Scaling technical operations** | Customers evaluate the organization as infrastructure, not only the product; multi-year buyers demand documentation, support and reliability guarantees. | Support playbooks, SLAs, logging, monitoring, incident response, observability. |
| **Scaling organizational functions** | Hiring, payroll, accounting, legal, financial reporting, compliance monitoring and contract management are needed regardless of headcount. | Systematize each function; automate where possible. |
| **No real GTM function** | Organic and founder-led growth hits a ceiling: flat user curves, rising CAC, a pipeline that moves only when the founder is involved. | Build a go-to-market engine with its own messaging per audience. |

## Exercises

### 1. Decide what only the founder should do
List the things only the founder should do at this stage (for example product-narrative decisions, board relationships, enterprise deals, founder-to-founder conversations). Everything else is a candidate for delegation or automation.

### 2. Stress-test delegation with the "one week away" test
Map every workflow, decision and approval currently routed through the founder. For each, ask what happens if the founder is unavailable for a week. Workflows that stall still need clearer handoff criteria, escalation paths or exception handling. Compare the result with the founder-only list from exercise 1. Use the bottleneck map in [templates.md](templates.md).

### 3. Close the enterprise-readiness gap
Pick the three most demanding prospects, or three ideal customers. For each, list the documentation, SLAs and support infrastructure its procurement team would expect before a multi-year contract, and where the company falls short. Sequence the technical work (hardening, observability, incident tooling) and documentation work (product docs, support playbooks, SLAs) from that gap analysis. Keep documentation current by tying updates to product changes.

### 4. Build the GTM function
Create foundations first: market segmentation, messaging architecture, analyst-relations strategy, sales playbooks, and the investor-facing metrics narrative. Each audience (users, enterprise buyers, analysts, investors) has its own vocabulary and standards; translate the same value proposition for each. Then run the execution layer: content pipelines, outbound sequences, briefing logistics, PR cadence, CRM hygiene, pipeline reporting. Build technical sales assets (interactive demo environments, integration docs, sandbox tenants, API references, one-pagers) so the motion runs asynchronously.

### 5. Turn domain expertise into a moat
Capture the founder's knowledge (jargon, regulatory gotchas, edge cases, reasons the obvious answers fail) into structured, searchable context, and encode recurring workflows as reusable routines that run the same way every time. Then:
- Identify one edge case a generic competitor would get wrong in the vertical, and build a dedicated test case from a scenario actually seen. Keep adding every new edge case; the test suite becomes a map of the moat.

### 6. Compound user data into advantage
Audit the interaction data collected (what outputs are accepted or rejected, how engagement evolves). Identify the three highest-signal behavioral patterns and design a feedback loop turning each into systematic improvement. Draft a one-page moat narrative: how the data flywheel works, how long it has been running, and why a well-resourced competitor starting today could not replicate it quickly. Be honest about how long that lead actually is.

### 7. Create workflow lock-in
Map customers by integration depth: which workflows they built on the product and which integrations they depend on. Build native integrations, APIs, webhooks and SDKs so customers can build on top of the product. For the top ten customers, document automations, dependencies, team workflows that run through the product, and an estimate of switching cost; then look for the integration types that create the deepest lock-in and find the customers still at the surface.

## Stage output

Deliver: a founder-only priority list, a bottleneck map with failure points and fixes, an enterprise gap analysis with sequencing, GTM foundations per audience, a moat evidence file (edge-case suite, data-flywheel summary, integration-depth audit), and a verdict on the exit-threshold test.
