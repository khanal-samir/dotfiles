## Commit Message Convention

When generating commit messages, always follow the conventional commit format:

```
type(scope?): subject
```

### Allowed Types
feat, fix, ci, chore, docs, test, style, refactor, wip, pref, build, revert, remove

### Rules
- The first line must match: `type(optional-scope): description`
- Scope is optional but encouraged when relevant
- Maximum 200 characters per commit message
- Output a SINGLE LINE only — no body, no footers, no bullet points, no multi-line text
- Pack all meaningful detail into that one line while keeping it readable
- Use lowercase in the type/scope
- Do not end the subject with a period
