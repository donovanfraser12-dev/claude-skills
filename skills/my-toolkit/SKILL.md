---
name: my-toolkit
description: My whole toolkit in one place - which installed skill to use for any job (ideas, planning, building, design, debugging, testing, review, shipping, reading the web), the website-building pipeline, and how to reinstall everything. Use when starting any project or website, when unsure which of the overlapping skills to use, or when a skill I expect is missing.
---

# My toolkit

I have six toolkits installed and they overlap. Use **one skill per job**, as chosen below, and do not run a second skill that does the same job. If a toolkit auto-fires a skill for a job that is already done, skip it.

## What each toolkit is

| Toolkit | What it is | How skills are named |
|---|---|---|
| gstack | Product + engineering workflow: idea, plan reviews, QA in a real browser, review, ship | `/office-hours`, `/review`, `/qa`, `/gstack-ship` |
| superpowers | Disciplined coding process: plans, executing plans with subagents, worktrees | `superpowers:writing-plans` etc. |
| mattpocock-skills | Sharp single-purpose skills: grilling, TDD, bug diagnosis, prototypes | `mattpocock-skills:tdd` etc. |
| GSD Core | A complete, separate plan-and-build system with phases and roadmaps | `/gsd-*` |
| taste-skill | Builds polished company websites with a real-browser check | `taste-skill:design-taste-frontend` |
| impeccable | Design critique, audit and polish for any frontend | `/impeccable critique`, `/impeccable polish` |
| Agent Reach | Read-only reading of GitHub, YouTube, Reddit, X and more | `agent-reach` skill, `agent-reach` command |

## Which skill for which job

| Job | Use | Not these duplicates |
|---|---|---|
| Shape an idea | `/office-hours` | `superpowers:brainstorming`, `/gsd-explore` |
| Stress-test a plan or idea | `mattpocock-skills:grilling` | |
| Write the build plan | `superpowers:writing-plans` | `/gsd-plan-phase` |
| Review the plan | `/plan-eng-review` (or `/autoplan` for product + design + eng) | `/gsd-review` |
| Design direction and page build | `taste-skill:design-taste-frontend` | gstack design skills, `/gsd-ui-phase` |
| Throwaway prototype | `mattpocock-skills:prototype` | `/gsd-sketch`, `/gsd-spike` |
| Build from the plan | `superpowers:subagent-driven-development` | `/gsd-execute-phase` |
| Tests first | `mattpocock-skills:tdd` | `superpowers:test-driven-development` |
| Debugging | `mattpocock-skills:diagnosing-bugs` | `superpowers:systematic-debugging`, `/gsd-debug` |
| Design polish | `/impeccable critique` then `/impeccable polish` | `/gsd-ui-review` |
| Test in a browser | `/qa` | |
| Code review | `/review` | `mattpocock-skills:code-review`, `superpowers:requesting-code-review`, `/gsd-code-review` |
| Ship (PR) | `/gstack-ship` | `/gsd-ship` |
| PR description only | `mattpocock-skills:pr` | |
| Read a YouTube video, Reddit thread, tweet, GitHub page | `agent-reach` | |

Use GSD's `/gsd-*` workflow only when I say I want GSD for a project; then let GSD run the whole project and do not mix in superpowers or gstack planning.

## Website pipeline

1. Idea: `/office-hours`, then `mattpocock-skills:grilling`.
2. Plan: `superpowers:writing-plans`, then `/plan-eng-review`.
3. Design: `taste-skill:design-taste-frontend`.
4. Prototype (optional): `mattpocock-skills:prototype`.
5. Build: `superpowers:subagent-driven-development`, with `mattpocock-skills:tdd`.
6. Bugs: `mattpocock-skills:diagnosing-bugs`.
7. Polish: `/impeccable critique`, then `/impeccable polish`.
8. QA: `/qa` against the local dev server.
9. Ship: `/review`, then `/gstack-ship`.

Stop after each stage and tell me what was done before starting the next. For a one- or two-page site, skip stages 1, 2 and 4.

## If something is missing

Run `install.sh` from the root of this repo. It installs every toolkit above and is safe to run again. In cloud sessions:
- gstack's browser needs `GSTACK_CHROMIUM_PATH=/opt/pw-browsers/chromium`.
- impeccable needs `impeccable.style` in the environment's allowed sites.
- Agent Reach can only read sites the environment allows; YouTube, Reddit and X are blocked there.
