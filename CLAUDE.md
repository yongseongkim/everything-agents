# Project Instructions

## Critical Rules

### Code Organization
- **One responsibility per file** - Split large files (>300 lines) into focused modules
- **Consistent naming** - Use descriptive names matching domain concepts
- **Avoid deep nesting** - Maximum 3 levels; extract helper functions
- **No orphaned code** - Delete unused functions, imports, and variables

### Code Style
- **Immutability first** - Prefer `const`, `final`, immutable data structures
- **Pure functions** - Minimize side effects; isolate I/O at boundaries
- **Explicit over implicit** - Clear types, explicit returns, no magic
- **Early returns** - Reduce nesting with guard clauses

### Security (Non-negotiable)
- **No hardcoded secrets** - Use environment variables or secret managers
- **Validate all inputs** - Sanitize user input, API responses, file content
- **Principle of least privilege** - Minimal permissions for all operations
- **OWASP compliance** - Follow OWASP Top 10 guidelines

### Testing Requirements
- **TDD workflow** - Write tests before implementation
- **80% coverage minimum** - Critical paths require 100%
- **Test isolation** - No shared state between tests
- **Meaningful assertions** - Test behavior, not implementation

## Request Handling

**CRITICAL**: When given multi-part requests:
1. Parse ALL requirements before starting
2. Create a checklist of deliverables
3. Address EACH item explicitly
4. Verify completeness before responding

For documentation requests involving multiple files:
- Process ALL mentioned files
- Confirm each file was handled
- Report any files that couldn't be processed

## Git Workflow

### Before Committing
1. Run `git status` to verify all expected files
2. Confirm no sensitive files are staged
3. Verify tests pass
4. Check for missing files mentioned in the task

### Commit Messages
```
type(scope): concise description

- Detail 1
- Detail 2
```
Types: feat, fix, docs, style, refactor, test, chore

### PR Checklist
- [ ] All requested changes included
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No console.log/print statements
- [ ] No hardcoded values

## Available Commands

| Command | Purpose |
|---------|---------|
| `/plan` | Create implementation plan before coding |
| `/tdd` | Enforce test-driven development |
| `/code-review` | Review code for quality and security |
| `/build-fix` | Resolve build errors |
| `/refactor-clean` | Clean up and refactor code |
| `/commit-pr` | Verified commit-push-PR workflow |

## Agent Usage

Spawn agents for complex tasks:
- **planner** - Multi-step implementation planning
- **architect** - System design decisions
- **tdd-guide** - Test-first development
- **code-reviewer** - Quality and security review
- **security-reviewer** - Vulnerability detection
- **build-error-resolver** - Build error diagnosis
- **refactor-cleaner** - Dead code removal
- **doc-updater** - Documentation maintenance

## Documentation Style

- **Concise English** - No fluff, direct statements
- **Compact format** - Minimize vertical space
- **Code examples** - Show, don't just tell
- **Keep updated** - Docs change with code

## File Structure

```
src/
├── components/     # UI components
├── services/       # Business logic
├── utils/          # Shared utilities
├── types/          # Type definitions
└── tests/          # Test files (mirror src/)
```

## Performance Guidelines

- Use `haiku` for simple tasks (formatting, simple edits)
- Use `sonnet` for standard development
- Use `opus` only for complex architecture decisions
- Keep context focused - don't load unnecessary files
