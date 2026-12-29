# ai-boilerplate

## Global in VS Code-Profilen verwenden

VS Code erkennt persönliche Copilot-Skills unter `~/.copilot/skills/`. Der
Ordner liegt außerhalb der einzelnen VS-Code-Profile; dort installierte Skills
sind daher in allen Profilen und Workspaces verfügbar.

Vom Repository-Stamm aus installieren oder nach Änderungen aktualisieren:

```sh
just install-skill
```

In VS Code danach einen neuen Chat starten und `/commit-free-form` aufrufen.
Weitere Informationen:
[Agent Skills in VS Code](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference#_skill-locations).