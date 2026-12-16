---
name: website-workflow
description: My pipeline for building a website with the toolkits I have installed (gstack, superpowers, mattpocock-skills, GSD, taste-skill, impeccable). Use when starting, planning, building, designing, testing or shipping a website, or when unsure which of the overlapping skills to use for a step.
---

# Website workflow

Several installed toolkits overlap. Use exactly one skill per stage, as listed here, and do not run a second skill that does the same job. If a toolkit auto-fires a skill for a stage that is already done, skip it.

## Stages

1. **Idea**: `/office-hours` (gstack) to pin down who the site is for and what v1 includes. Then `mattpocock-skills:grilling` to stress-test it.
2. **Plan**: `superpowers:writing-plans` for the step-by-step plan, then `/plan-eng-review` (gstack) to check it.
3. **Design direction**: `taste-skill:design-taste-frontend` for the look and the build of each page.
4. **Prototype** (optional): `mattpocock-skills:prototype` for a throwaway version of a risky page or piece of logic.
5. **Build**: `superpowers:subagent-driven-development` to work through the plan, with `mattpocock-skills:tdd` for tests.
6. **Bugs**: `mattpocock-skills:diagnosing-bugs`.
7. **Polish**: `/impeccable critique`, then `/impeccable polish` on each finished page.
8. **QA**: `/qa` (gstack) against the local dev server.
9. **Review and ship**: `/review` (gstack), then `/gstack-ship`.

## Small sites

For a one- or two-page site, skip stages 1, 2 and 4: go straight to design direction, build, polish, QA and ship.

## Do not use (duplicates of the stages above)

- GSD's `/gsd-*` workflow, unless I say I want GSD for this project. It is a whole separate plan-and-build system.
- `superpowers:test-driven-development`, `superpowers:systematic-debugging`, `superpowers:requesting-code-review`.
- `mattpocock-skills:code-review`, `/gsd-code-review`.
- gstack's design skills and `/gsd-ui-phase` when taste-skill is already handling the design.
