---
name: commit-free-form
description: Commit staged or unstaged changes using the standard free-form Git commit style, adding a useful explanatory body when appropriate and AI attribution only when explicitly requested. Use when the user asks to 'commit', 'commit changes', 'create a commit', 'save my work', or 'check in code'.
---
<!-- based https://github.com/microsoft/vscode/blob/main/src/vs/sessions/skills/commit/SKILL.md -->

# Commit Changes

Help the user commit code changes with a well-crafted commit message derived from the diff, following the conventions already established in the repository.

## Guidelines

- **Never amend existing commits** without asking.
- **Never force-push or push** without explicit user approval.
- **Never skip pre-commit hooks** (do not use `--no-verify`).
- **Never skip signing commits** (do not use `--no-gpg-sign`).
- **Never revert, reset, or discard user changes** unless the user explicitly asked for that.
- Do not add `Co-authored-by` trailers or other AI attribution unless the user explicitly asks for it.
- Check for obvious secrets or generated artifacts that should not be committed. If something looks risky - ask the user.
- When in doubt about staging, convention, or message content — ask the user.

## Workflow

### 1. Use the standard free-form Git commit style

Git does not enforce one universal commit message format. Unless the user or repository explicitly requires a structured convention such as Conventional Commits, use the widely followed free-form style:

- Write a concise subject in the imperative mood (for example, `Add commit workflow skill`).
- Keep the subject to about 50 characters when practical.
- Separate the subject from the body with a blank line.
- Add a body when it provides useful context: explain the motivation, reasoning, or impact rather than repeating the diff. Wrap body paragraphs at about 72 characters.
- Do not add a body just to make a small change sound more substantial.

Reference: [Pro Git — Commit Guidelines](https://git-scm.com/book/en/v2/Distributed-Git-Contributing#_commit_guidelines).

### 2. Check repository status

```
git status --short
```

- If there are **no changes** (working tree clean, nothing staged), inform the user and stop.
- If there are **staged changes**, proceed with those and do not stage any unstaged changes.
- If there are **only unstaged changes**, stage everything (`git add -A`), and proceed with those.

### 3. Generate the commit message

Obtain the full diff of what will be committed:

```bash
git diff --cached --stat
git diff --cached
```

Using the diff and the free-form Git style from step 1, draft a commit message with:

- A concise **subject line** (about 50 characters when practical) that summarises the change in the imperative mood.
- A **body** when it adds useful context, especially the motivation or impact; keep it proportional to the change.
- Reference issue/ticket numbers when they appear in branch names or related context.
- Focus on the intent of the change, not a file-by-file inventory.

### 4. Commit

Construct the `git commit` command with the generated message.

Execute the commit:

```
git commit -m "<subject>" -m "<body>"
```

### 5. Confirm

After the commit:

- Run `git status --short` to confirm the commit completed.
- Run `git log --oneline -1` to show the new commit.
- If pre-commit hooks changed files or blocked the commit, summarize exactly what happened.
- If hooks rewrote files after the commit attempt, do not amend automatically. Tell the user what changed and ask whether they want you to stage and commit those follow-up edits.
