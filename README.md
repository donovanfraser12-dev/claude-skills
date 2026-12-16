# claude-skills

My personal Claude Code skills, packaged as a plugin.

## Install

```
claude plugin marketplace add donovanfraser12-dev/claude-skills
claude plugin install my-skills@claude-skills
```

## Reinstall everything

Run `./install.sh`. It installs every toolkit the `my-toolkit` skill relies on.

## Add a skill

1. Create `skills/<skill-name>/SKILL.md` with `name` and `description` front matter.
2. Add `"./skills/<skill-name>"` to the `skills` list in `.claude-plugin/marketplace.json`.
3. Push, then run `claude plugin marketplace update claude-skills`.

## Skills

- **my-toolkit**: every installed toolkit, which skill to use for each job, the website pipeline, and how to reinstall it all.
