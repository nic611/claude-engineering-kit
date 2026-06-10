# /tdd - Test-Driven Development Mode

Enter TDD workflow for the specified component or function.

**Target:** $ARGUMENTS

## Usage

```
/tdd ComponentName
/tdd path/to/file.js
/tdd "UserAuth component with login/logout"
```

## Workflow

1. Analyze the target code
2. Generate failing test first
3. Guide implementation to pass test
4. Suggest refactoring opportunities

## Output

- Test file with comprehensive coverage
- Step-by-step TDD guidance
- Coverage estimate

## Delegates to

Agent: tdd-agent (sonnet)
