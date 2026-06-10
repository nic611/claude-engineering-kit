# Core Rules (always loaded)

## Code Style
- Component <200 lines, function <50 lines
- PascalCase components, useX hooks, UPPER_SNAKE constants, handleX handlers
- Import order: React/external → internal absolute → relative → styles
- Task changes 3+ files → stop, break down first, get approval
- No: `any` type, inline styles, magic numbers, nested ternary >1 (console.log 由 hook 攔)

## Testing
- 85%+ coverage: branches, functions, lines, statements
- TDD: Red → Green → Refactor
- Mock external APIs only, reset in beforeEach, use jest.spyOn
- No: it.skip() without ticket, hardcoded setTimeout (use waitFor), testing implementation details

## Security
- .env in .gitignore, sanitize user inputs, no PII in logs (hardcoded secrets 由 hook 攔)
- No: dangerouslySetInnerHTML with user input, eval(userInput)

## Git
- Format: type(scope): description (feat/fix/refactor/test/docs/chore)
- Branch: feature/x, fix/x, refactor/x
- main = primary branch, merge promptly, check diff both ways before merge
- No: force push main, commit secrets, skip hooks
