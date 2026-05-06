# plannie

Do you ever feel like you're getting lazy with your plans?

Try Plannie, an AI agent skill that keeps you more involved in the planning process, so your planning skills stay sharp while you get more detailed plans out of your AI agents.

Plannie helps make the outcome of your plans more detailed and more aligned to what you actually need.

It does this by giving you a more tailored Q&A for your plan, with structure and repeated checking at each step, so the final outcome stays accurate to your answers. The goal is to get a plan detailed enough that execution can be one-shotted, without needing repeated chats to explain what you wanted.

I find this works better than using the built-in planner because it helps me get a stronger outcome from my plans, so I can spend less time prompting and more time moving toward my goals.

decision-led planning for agents

Turn fuzzy feature ideas into implementation-ready handoff plans through guided Q&A, repo inspection, explicit decisions, and a final self-reviewed Markdown spec.

Plannie is a Codex skill for when you do not want an agent to guess the architecture from a one-line request. It slows the moment down just enough to ask the important questions, preserve the answers, and produce a plan another engineer or agent can execute.

## Why

Most agent build failures start before code: unclear scope, hidden product decisions, missing rollout rules, or a plan that sounds confident but was never grounded in the repo.

Plannie gives the agent a planning ritual:

- inspect the project before proposing architecture
- ask one decision question at a time
- let the user choose planning depth
- split UI/design choices from implementation choices
- record answers in a temp ledger
- write a decision-faithful handoff Markdown file
- review the handoff against the ledger before finishing

## Before / After

### Normal Agent

> "I'll create a dashboard route, add a component, wire it into auth, and run tests."

Looks productive. May still invent product decisions, miss existing architecture rules, or overwrite the user's intent.

### Plannie

> "First I'll inspect the repo, ground what exists, ask you how deep to plan, then lock the few decisions that would change the build. After that I'll write a handoff plan and review it against the answers."

Same agent. Better setup. Less architectural jazz hands.

## Install

Paste this into Codex:

```text
$skill-installer install https://github.com/Andrew2142/plannie/tree/main/plannie
```

If Plannie does not appear immediately, restart Codex and try:

```text
$plannie help me plan a feature
```

For other AI coding agents, paste this one-line instruction:

```text
Install Plannie from https://github.com/Andrew2142/plannie by running `npx --yes skills add https://github.com/Andrew2142/plannie.git -g -y`, verify it installed, and tell me if I need to restart the agent.
```

Preview without installing:

```bash
npx --yes skills add Andrew2142/plannie -l
```

## Usage

Trigger Plannie with requests like:

- `$plannie help me plan this feature`
- `use plannie and ask me questions`
- `create an agent plan for this migration`
- `turn this into an implementation handoff`
- `figure out the architecture before we build`

Plannie will:

1. make sure the planning target is clear
2. inspect the repo
3. share a brief grounded project note
4. ask you to pick planning heat
5. ask one decision question at a time
6. record decisions in a temp ledger
7. write the final handoff Markdown file
8. self-review the handoff against the ledger

## Planning Heat

| Heat | Question Budget | Best For |
|---|---:|---|
| Low | fewer than 10 | Small features, narrow fixes, quick agent handoffs |
| Medium | fewer than 20 | Normal product features and moderate refactors |
| High | fewer than 30 | Cross-module work, migrations, risky architecture |
| Extra | 40+ | Major system design, rewrites, multi-team decisions |

## What You Get

| Feature | What It Does |
|---|---|
| Repo-first grounding | Uses `rg`, README files, routes, services, schemas, and tests before asking design questions |
| Heat selection | Lets the user choose how deep the planning conversation should go |
| Design-first UI planning | Asks style/layout/copy decisions before implementation questions when HTML or frontend work is involved |
| Decision ledger | Preserves raw answers and locked interpretations in `/tmp` |
| Handoff template | Produces implementation-ready Markdown with architecture references, phases, tests, non-goals, and self-review |
| Revision support | Records changed answers without deleting history |

## Repo Layout

```text
plannie/
├── README.md
├── install.sh
├── install.ps1
├── LICENSE
└── plannie/
    ├── SKILL.md
    ├── agents/
    │   └── openai.yaml
    └── references/
        ├── handoff-template.md
        └── question-style.md
```

The installable skill is the nested `plannie/` folder. The root files are for GitHub launch, installation, and maintenance.

## Validate

```bash
bash -n install.sh
npx skills add . -l
```

Optional PowerShell syntax check when `pwsh` is installed:

```bash
pwsh -NoProfile -Command '$null = [scriptblock]::Create((Get-Content -Raw install.ps1))'
```

If you have Codex's `skill-creator` system skill installed locally, you can also run its stricter validator:

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" plannie
```

## Publish Checklist

- Create a GitHub repo named `plannie`.
- Run the validation commands.
- Commit and push.
- Confirm `npx skills add Andrew2142/plannie -l` lists `plannie`.
- Test the Codex `$skill-installer` line in a fresh agent session.

## License

MIT. Use it, fork it, improve it.
