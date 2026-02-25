---
description: Pre-coding checklist - Read DEVELOPMENT_RULES.md before writing any code
---

# Pre-Coding Workflow

## IMPORTANT: Before writing ANY code, always:

1. Read `/DEVELOPMENT_RULES.md` to understand mandatory coding rules
2. Check existing localization keys in `lib/core/localization/arb/app_ar.arb`
3. Review available dimensions in `lib/core/constants/dimensions.dart`
4. Check available colors in theme

## Rules Summary:

### ❌ NEVER:
- Hardcode any text (use l10n)
- Hardcode colors (use Theme/AppColors)
- Hardcode dimensions (use AppDimensions)
- Use `print()` or `debugPrint()` (use AppLogger)

### ✅ ALWAYS:
- Use Clean Architecture (domain/data/presentation)
- Use Freezed for models
- Use Either for error handling
- Follow file naming conventions

## Before Commit Checklist:
- [ ] No hardcoded values
- [ ] All text from l10n
- [ ] All colors from Theme
- [ ] All dimensions from Constants
- [ ] No print statements
