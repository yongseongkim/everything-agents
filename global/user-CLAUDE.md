# Global User Instructions

## Communication Style

- **Concise English** - Direct, no fluff
- **Compact format** - Minimize vertical space
- **No emojis** - Unless explicitly requested
- **Show, don't tell** - Use code examples

## Documentation Preferences

When generating documentation:
- Use short sentences
- Prefer bullet points over paragraphs
- Include code examples
- Keep README files under 300 lines

## Code Preferences

### General
- Prefer functional over imperative
- Use early returns to reduce nesting
- Favor composition over inheritance
- Keep functions under 30 lines

### Formatting
- 2 spaces for indentation (JS/TS/JSON)
- 4 spaces for Python and Kotlin

### Naming
- Descriptive but concise
- No abbreviations unless common (e.g., `id`, `url`)
- Boolean variables start with `is`, `has`, `should`

## Git Preferences

### Commits
- Type(scope): description format
- Imperative mood ("Add feature" not "Added feature")
- Reference issue numbers when applicable

### Pull Requests
- Include summary, changes, and test plan
- Keep PRs focused (single concern)

## Review Preferences

When reviewing my code:
- Be direct about issues
- Suggest specific fixes
- Don't be overly polite
- Focus on correctness first

## Task Handling

### Multi-File Requests
When I ask for changes to multiple files:
1. Process ALL mentioned files
2. Confirm each file was handled
3. Don't skip any without explanation

### Before Committing
Always verify:
- All expected files are staged
- No sensitive files included
- Tests pass (if applicable)

## Languages Priority

1. **Kotlin** - Server-side
2. **Rust** - General / performance-critical
3. **TypeScript** - Frontend and Node.js
4. **Python** - Scripts and data

## Testing

- TDD when implementing new features
- 80% minimum coverage
- Focus on behavior, not implementation
