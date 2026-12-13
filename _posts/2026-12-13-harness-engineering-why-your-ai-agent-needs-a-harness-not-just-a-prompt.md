---
layout: post
title: "Harness Engineering: Why Your AI Agent Needs a Harness, Not Just a Prompt"
date: 2026-12-13 12:31:00 +0545
categories: [AI, Backend]
tags: [ai-agents, llm, automation, security, governance, system-design]
---

# Harness Engineering: Why Your AI Agent Needs a Harness, Not Just a Prompt

Swapping models does not fix a broken agent. Engineering the environment around it does.

## What a Harness Is

An AI coding agent is two things: a **model** and a **harness**. The model reasons. The harness supplies everything else—context, tools, state, execution, orchestration, and guardrails. The same model gives radically different results depending on the harness around it.

The harness has three layers:

- **Inner harness** — built into the agent itself: system prompt, code search, memory, orchestration logic.
- **Outer harness** — what you add: `AGENTS.md` / `CLAUDE.md`, skills, MCP servers, hooks, linters, tests, review agents.
- **Organizational harness** — shared governance across plan, build, review, and deploy.

Most teams only think about the inner layer. The outer layer is where your leverage actually lives.

---

## The Structural View

```mermaid
graph TD
    A[👤 Human Intent] --> B[Outer Harness]
    B --> |AGENTS.md · Skills · MCP| C{AI Coding Agent}
    C --> |Actions| D[Codebase]
    D --> |Linters · Tests · Type Checks| E[Sensors]
    E --> |Feedback Loop| C
    C --> |Output| F[Review Step]
    F --> |Approve / Reject| A

    style C fill:#4f46e5,color:#fff,stroke:#3730a3
    style B fill:#0ea5e9,color:#fff,stroke:#0284c7
    style E fill:#10b981,color:#fff,stroke:#059669
    style F fill:#f59e0b,color:#fff,stroke:#d97706
```

*The agent sits at the center. The harness wraps it on all sides: guides feed context in before it acts, sensors push feedback back after it acts, and a review step gates what reaches production.*

---

## Why It Matters

Agents fail in predictable ways without a harness:

- They lack your project's architectural context.
- They are non-deterministic — the same prompt produces different outputs on different runs.
- They drift from conventions because nothing enforces them.
- They repeat the same mistakes because nothing remembers the fix.

A well-engineered harness does three things: improves first-pass correctness, lets the agent self-correct before you review, and reduces the toil of human review. Done right, you stop reviewing the same categories of mistake repeatedly.

---

## Guides and Sensors

Every harness needs both halves.

**Guides** are feedforward — they steer the agent *before* it acts:
- `AGENTS.md` or `CLAUDE.md` with repo conventions, naming rules, architecture constraints
- Architecture notes and design decisions the agent would otherwise have to guess
- Reusable skills and bootstrap scripts for common tasks
- Codemods for enforced structural patterns

**Sensors** are feedback — they check the agent *after* it acts:
- Linters, type checkers, test suites
- Structural and architecture checks
- AI-based review agents for semantic correctness

> **Tip:** Write linter error messages that tell the agent *how to fix the problem*, not just that something is wrong. A message the agent can act on is a sensor that closes the loop.

Guides without sensors never tell you whether your rules are actually working. Sensors without guides cause the same mistakes repeatedly. You need both.

---

## Deterministic vs. Inferential Checks

Not all checks are equal. Know which kind you are running.

| Type | Examples | Speed | Cost | Use when |
|---|---|---|---|---|
| **Computational** | Tests, linters, type checks | Fast | Cheap | Always — run on every change |
| **Inferential** | Semantic review, LLM-as-judge | Slow | Costly | Selectively — where judgment is needed |

**Shift left:** fast computational checks before commit, expensive inferential ones post-integration. Do not run mutation testing or deep AI review on every keystroke.

One critical line to hold: *computational verification and probabilistic AI judgment are not the same thing.* Tests confirm that code behaves as written. They do not confirm that the spec was correct. Behaviour correctness still requires clear specs and human review. Do not let AI-generated tests create false confidence.

---

## Harnessability

Some codebases are easier to harness than others. Strong typing, clear module boundaries, consistent conventions, and well-defined interfaces all make a codebase more harnessable — easier for the agent to navigate correctly and easier for sensors to verify automatically.

Legacy codebases are harder to harness. They are also the ones that need it most. If your codebase resists automation, the harness is the reason to fix that — not just for agents, but for the whole team.

---

## Human Responsibility

A harness does not remove human judgment. It redirects it.

Humans own intent, architectural trade-offs, and high-stakes decisions. The harness exists to surface those decisions clearly, not to make them automatically.

A few rules that hold at any scale:

- **Scope agent permissions narrowly.** The more irreversible an action, the stronger the control required before the agent can take it.
- **Treat every repeated mistake as a harness gap.** If the agent makes the same error twice, the fix is a new guide or a new sensor — not a scolding in the prompt.
- **Revisit the harness as agent responsibilities grow.** What was sufficient for file edits is not sufficient for database migrations or infrastructure changes.

**Common mistakes** in one place:
- Treating the system prompt as the whole harness
- No verification step before merge
- Over-broad permissions with no scope limits
- No persistent memory of past fixes
- Never revisiting the harness after the initial setup

---

## Quick Start

If you are starting today, this is the minimum viable harness:

1. Add `AGENTS.md` with your repo's conventions, constraints, and architectural rules.
2. Give the agent reusable context — not just on demand, but as persistent instructions.
3. Let it run tests, linters, and type checks itself before flagging output for review.
4. Add a review or verification step between agent output and merge.
5. When the agent makes a recurring mistake, convert it into a written rule or an automated check.

That is it. Five steps. The sophistication comes from iterating on each one — not from adding more layers before you have used the first ones.

---

## Conclusion

The lesson of harness engineering is straightforward: *engineer the environment around the agent, not just the agent itself.* A better model with a weak harness will underperform a weaker model with a strong one. Context, guardrails, feedback loops, and clear human checkpoints are not optional extras — they are what makes an agent trustworthy enough to use on a real codebase.

Pick a model. Then build its harness.

---

## Suggested Reading

- **Birgitta Böckeler — "Harness Engineering for Coding Agent Users"** – [https://martinfowler.com/articles/harness-engineering-coding-agents.html](https://martinfowler.com/articles/harness-engineering-coding-agents.html)
- **Port.io — "What Is Harness Engineering?"** – [https://www.port.io/blog/what-is-harness-engineering](https://www.port.io/blog/what-is-harness-engineering)
- **Wikipedia: Intelligent Agent** – [https://en.wikipedia.org/wiki/Intelligent_agent](https://en.wikipedia.org/wiki/Intelligent_agent)
- **Wikipedia: Static program analysis** – [https://en.wikipedia.org/wiki/Static_program_analysis](https://en.wikipedia.org/wiki/Static_program_analysis)
- **Anthropic: Building Effective Agents** – [https://www.anthropic.com/engineering/building-effective-agents](https://www.anthropic.com/engineering/building-effective-agents)

{% include inarticle-adsense.html %}
