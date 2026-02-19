# Session Template

**Copy this file for each new session**

---

## 📅 Session Start

**Date**: YYYY-MM-DD
**Session Number**: #
**Phase**: {1-4}
**Branch**: `feature/step{N}-{description}`
**Previous Tag**: `v1.X.X-step{N}-STATUS`

---

### 🎯 Context from Last Session

**Last Completed Task**:
```
{Brief description of what was done}
```

**Last Commit**: `{commit-hash}`

**Current Status**: {WIP/TESTING/DONE}

---

### 📋 Goals for This Session

Priority order:
1. [ ] **{Goal 1 - MUST DO}**
2. [ ] {Goal 2 - SHOULD DO}
3. [ ] {Goal 3 - NICE TO HAVE}

---

### ⚠️ Known Issues

| Issue | Severity | Status |
|-------|----------|--------|
| {Issue 1} | {High/Med/Low} | {Open/In Progress} |
| {Issue 2} | {High/Med/Low} | {Open/In Progress} |

---

### 🔧 Before Starting

```bash
# Checklist
git status                    # Check working directory
git pull origin main          # Get latest changes
git checkout -b feature/...   # Create branch if needed
git log --oneline -5          # Check recent commits
```

---

## 📝 Session Notes

*(Use this section for detailed notes during the session)*

### Time Log

| Time | Activity | Notes |
|------|----------|-------|
| :00  | Start session |  |
| :30  | {Task 1} |  |
| 1:00 | {Task 2} |  |
| 1:30 | {Task 3} |  |

### Decisions Made

1. **{Decision 1}**
   - Reason: {Why}
   - Impact: {What changes}

2. **{Decision 2}**
   - Reason: {Why}
   - Impact: {What changes}

### Code Changes

Files modified:
- `path/to/File1.swift` - {Change description}
- `path/to/File2.swift` - {Change description}

### Test Results

| Test | Device | Result | Notes |
|------|--------|--------|-------|
| {Test name} | {Device} | ✅/❌ | {Details} |

---

## 🏁 Session End

**End Time**: HH:MM
**Total Duration**: X hours

---

### ✅ Work Completed

- ✅ {Completed task 1}
- ✅ {Completed task 2}
- ✅ {Completed task 3}

**Completion %**: XX%

---

### ⚠️ Work in Progress

- ⚠️ {Partial task 1} - {What's done, what's left}
- ⚠️ {Partial task 2} - {What's done, what's left}

---

### 🐛 Issues Found

| Issue | Description | Proposed Solution |
|-------|-------------|-------------------|
| {Bug 1} | {What happened} | {How to fix} |
| {Bug 2} | {What happened} | {How to fix} |

---

### 🎯 Next Session Goals

1. **{Next goal 1}**
2. **{Next goal 2}**
3. **{Next goal 3}**

---

### 💾 Git State

```bash
# Fill in actual values
Current branch: {branch-name}
Modified files: {number}
Staged files: {number}
Untracked files: {number}
```

**Commit Required**: {Yes/No}

**Proposed Commit Message**:
```
{type}: {short description}

{Detailed explanation if needed}

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

**Proposed Tag**: `v1.X.X-step{N}-{STATUS}`

---

### 📊 Progress Update

```
Phase {N}: [████░░░░░░] XX%

Cumulative:
Phase 1: [█████░░░░░] XX%
Phase 2: [░░░░░░░░░░] 0%
Phase 3: [░░░░░░░░░░] 0%
Phase 4: [░░░░░░░░░░] 0%
```

---

### 📌 Checkpoint Status

**Current Checkpoint**: `CP-{PHASE}-{NUMBER}`
**Status**: {START/TESTING/DONE/BLOCKED}

**Checkpoint File**: `docs/checkpoints/CP-{PHASE}-{NUMBER}.md`

---

### 🔗 Related Resources

- [Project Governance](../PROJECT_GOVERNANCE.md)
- [Checkpoint Template](./CHECKPOINT_TEMPLATE.md)
- [Previous Session](./SESSIONS/SESSION-YYYY-MM-DD-PREV.md)

---

## 📤 Handoff Notes for Next Session

*(Use this section to provide context for the next person or your future self)*

**To Continue From**:
1. Branch: `{branch-name}`
2. Last file edited: `{file.swift}`
3. Last line of code: `{line number}`
4. What needs to be done: `{next task}`

**Important Context**:
- {Any important context that shouldn't be lost}
- {Decisions that were made}
- {Things that didn't work}
- {Things to avoid}

---

**Session Status**: ✅ COMPLETE / ⚠️ PARTIAL / ❌ BLOCKED
**Next Session Date**: YYYY-MM-DD

---

**Document Version**: 1.0
**Template Last Updated**: 2025-02-19
