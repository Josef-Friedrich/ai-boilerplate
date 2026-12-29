# ai-boilerplate

## Use globally across VS Code profiles

VS Code detects personal Copilot skills under `~/.copilot/skills/`. This
directory is outside the individual VS Code profiles, so skills installed
there are available across all profiles and workspaces.

Install from the repository root or update after making changes:

```sh
just install-skill
```

Then start a new chat in VS Code and invoke a skill:

- `/commit-free-form` creates a commit with a suitable message.
- `/prepare-release` proposes a SemVer version based on the changes,
  updates the relevant version files, and maintains the changelog. Unless
  explicitly requested, the skill does not create a commit, tag, or release.

For more information:
[Agent Skills in VS Code](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference#_skill-locations).