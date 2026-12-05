# AI-Native Startup Skill

**`startup-stage-coach`**: an [Agent Skill](https://agentskills.io/specification) that coaches founders of AI-native startups through the four stages of the journey (**Idea → MVP → Launch → Scale**) with an evidence-first approach.

When building is cheap and fast, the scarce resource is judgment. This skill makes your AI assistant act like a rigorous startup advisor: it works out which stage you are in, checks your evidence against that stage's exit criteria, names the failure modes most likely to hit you right now, runs the next exercise with you, and ends with one concrete action for the week.

## What it does

| Stage | Question | Exit criterion |
|---|---|---|
| **Idea** | Is this worth building? | Problem-solution fit from real conversations |
| **MVP** | What should we build first? | Product-market-fit evidence: retention, revenue or referrals |
| **Launch** | Can the business grow repeatably? | Repeatable channels, production-ready product, no founder bottleneck |
| **Scale** | Is it sustainable without me? | Systematic growth, enterprise-grade operations, defensible moat |

Included workflows and templates: hypothesis sharpening, devil's-advocate analysis, competitor tier mapping, interview-question audits, evidence ledger, scope document with amendment criteria, project-context-file skeleton, pre-launch metrics plan, security-review brief, founder bottleneck map, enterprise gap analysis, moat and lock-in audits.

## Example prompts

- "I have an idea for a tool that helps freight brokers reconcile invoices. Where am I and what should I do first?"
- "We have 2,000 signups from a launch but no revenue. Do we have product-market fit?"
- "Audit my interview questions before I send outreach." (paste your questions)
- "I'm the bottleneck for support and releases. Help me build a delegation plan."
- "An enterprise prospect wants SOC 2. What do I need to prepare?"

## Install

### Claude Code (plugin marketplace)

```
/plugin marketplace add GITHUB_USER/startup-stage-coach
/plugin install startup-stage-coach@ai-native-startup-skills
```

### Claude Code (manual copy)

Copy the skill folder into your personal or project skills directory:

```bash
git clone https://github.com/GITHUB_USER/startup-stage-coach.git
cp -r startup-stage-coach/skills/startup-stage-coach ~/.claude/skills/        # personal
# or: cp -r startup-stage-coach/skills/startup-stage-coach .claude/skills/    # this project only
```

### Claude.ai

Build the upload package and add it under **Customize → Skills** (see the [Claude help center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills)). Skills require code execution to be enabled.

```bash
./scripts/package.sh   # creates dist/startup-stage-coach.zip with the skill folder as the zip root
```

### Other agents that support the Agent Skills format

The folder follows the open [Agent Skills specification](https://agentskills.io/specification), so any compatible client can load `skills/startup-stage-coach/` from its own skills directory.

## Repository layout

```
.claude-plugin/
  marketplace.json          # makes this repo installable as a Claude Code marketplace
  plugin.json               # plugin manifest
skills/startup-stage-coach/
  SKILL.md                  # entry point: workflow, rules, output format (loaded when triggered)
  references/               # loaded only when needed (progressive disclosure)
    idea-stage.md
    mvp-stage.md
    launch-stage.md
    scale-stage.md
    templates.md
evals/evals.json            # three scenarios to test the skill with and without it loaded
scripts/package.sh          # builds the zip for Claude.ai upload
```

## How skills work (short version)

A skill is a folder with a `SKILL.md` file: YAML frontmatter (`name`, `description`) plus Markdown instructions. At startup the agent loads only each skill's name and description (roughly 100 tokens). If a request matches a description, it loads the full `SKILL.md`, and it reads files in `references/` or runs scripts only when the task needs them. This is called *progressive disclosure*, and it is why the `description` is the most important line in any skill: it decides when the skill fires.

## Learn to build your own skills

Official:
- [Agent Skills specification](https://agentskills.io/specification) (frontmatter fields, naming rules, directory conventions)
- [Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) (concise instructions, degrees of freedom, evaluation-driven development, checklist)
- [Equipping agents for the real world with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills) (Anthropic Engineering design post)
- [The Complete Guide to Building Skills for Claude](https://resources.anthropic.com/hubfs/The-Complete-Guide-to-Building-Skill-for-Claude.pdf) (Anthropic PDF guide)
- [anthropics/skills](https://github.com/anthropics/skills) (official example skills, spec and template)
- [How to create custom skills](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) and [How to create a skill with Claude through conversation](https://claude.com/resources/tutorials/how-to-create-a-skill-with-claude-through-conversation)
- [Claude Code: create a plugin marketplace](https://code.claude.com/docs/en/plugins/create-marketplace) (how this repo is distributed)

Community walkthroughs:
- [How to create a Claude skill (DEV Community)](https://dev.to/skillgild/how-to-create-a-claude-skill-1ad7)
- [Claude Code Skills on GitHub: how to find, install and build them (allthings.how)](https://allthings.how/claude-code-skills-on-github-how-to-find-install-and-build-them/)
- [Anthropic's Complete Guide to Claude Skills Building (KDnuggets)](https://www.kdnuggets.com/anthropics-complete-guide-to-claude-skills-building)

Security note: skills can include scripts and instructions that your agent will follow. Read any third-party skill before installing it. This skill contains Markdown only and no executable code.

## Origin and attribution

The stage model and many of the exercises are inspired by Anthropic's ebook *The Founder's Playbook: Building an AI-Native Startup*. This repository is an independent, community-written distillation in its own words; it does not reproduce the ebook and is **not affiliated with, endorsed by, or an official product of Anthropic**. Refer to the original publication for the full text.

This skill provides general educational frameworks, not legal, financial, security-audit or investment advice. AI-assisted security and compliance reviews do not replace qualified professionals.

## Contributing

Issues and pull requests are welcome, especially: new stage-specific exercises, real-world evals that fail, and trigger-description improvements. Before opening a PR:
1. Keep `SKILL.md` under 500 lines and references one level deep.
2. Run `skills-ref validate skills/startup-stage-coach` (`pip install skills-ref`).
3. Run `claude plugin validate .` if you use Claude Code.
4. Add or update an eval in `evals/evals.json` for any behavior you change.

## License

[MIT](LICENSE)
