---
description: Diagnose and resolve build errors, type errors, and compilation issues
---

# /build-fix Command

Diagnose and fix build, type, or compilation errors.

## Instructions

### 1. Capture Error
Run the build command and capture full output:
```bash
npm run build 2>&1 | head -100
# or
python -m py_compile src/**/*.py 2>&1
# or
./gradlew build 2>&1
# or
cargo build 2>&1
```

### 2. Categorize Error

| Category | Indicators |
|----------|------------|
| Type Error | "Type 'X' is not assignable" |
| Import Error | "Cannot find module" |
| Syntax Error | "Unexpected token" |
| Linker Error | "undefined reference" |

### 3. Locate Source
- Find exact file and line
- Check recent changes
- Identify root cause

### 4. Apply Fix
- Fix root cause, not symptom
- Verify fix doesn't break other code
- Run full build to confirm

### 5. Output Format

```markdown
## Build Error Resolution

### Error
```
[Full error message]
```

### Analysis
- **Category**: [Type/Import/Syntax/etc.]
- **File**: path/file.ts:42
- **Root Cause**: [Explanation]

### Fix Applied
```diff
- [old code]
+ [new code]
```

### Verification
```bash
[command to verify]
```
✅ Build successful

### Prevention
[How to prevent this in future]
```

## Common Fixes

| Error | Fix |
|-------|-----|
| Missing module | `npm install X` |
| Type mismatch | Update type annotation |
| Import not found | Check path/extension |
| Circular import | Restructure imports |

## Usage

```
/build-fix
/build-fix TypeError in auth module
/build-fix Cannot find module 'lodash'
```
