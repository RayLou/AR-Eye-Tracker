# Checkpoint Template

**Copy to**: `docs/checkpoints/CP-{PHASE}-{NUMBER}.md`

---

# Checkpoint CP-{PHASE}-{NUMBER}

**Phase**: {N} - {Phase Name}
**Checkpoint Number**: {N}
**Status**: 🟢 IN_PROGRESS / 🟡 TESTING / 🔴 BLOCKED / ✅ DONE
**Created**: YYYY-MM-DD
**Last Updated**: YYYY-MM-DD

---

## 📋 Overview

### Checkpoint Goals

{Brief description of what this checkpoint achieves}

### Success Criteria

- [ ] {Criteria 1}
- [ ] {Criteria 2}
- [ ] {Criteria 3}

### Exit Metrics

| Metric | Target | Current | Status |
|--------|--------|---------|--------|
| {Metric 1} | {Value} | {Value} | {✅/❌} |
| {Metric 2} | {Value} | {Value} | {✅/❌} |

---

## ✅ Task Progress

### Completed Tasks

- ✅ **{Task 1}**
  - Completed: YYYY-MM-DD
  - Notes: {Any notes}

- ✅ **{Task 2}**
  - Completed: YYYY-MM-DD
  - Notes: {Any notes}

### In Progress Tasks

- ⚠️ **{Task 3}** - {XX%}
  - Started: YYYY-MM-DD
  - Blockers: {Any blockers}
  - Next: {Next steps}

### Pending Tasks

- ❌ **{Task 4}**
  - Priority: {High/Med/Low}
  - Estimated: {X hours}
  - Dependencies: {Any dependencies}

---

## 🧪 Testing Results

### Test Environment

| Device | Model | OS Version | Test Date |
|--------|-------|------------|-----------|
| {Device 1} | {Model} | {iOS} | {Date} |
| {Device 2} | {Model} | {iOS} | {Date} |

### Test Cases

| Test | Expected | Actual | Status | Notes |
|------|----------|--------|--------|-------|
| {Test 1} | {Expected} | {Actual} | ✅/❌ | {Notes} |
| {Test 2} | {Expected} | {Actual} | ✅/❌ | {Notes} |

### Performance Metrics

```
CPU Usage: {XX}%
Memory: {XX} MB
FPS: {XX}
Latency: {XX} ms
```

---

## 🐛 Issues and Blockers

### Open Issues

| Issue ID | Severity | Description | Status | Owner |
|----------|----------|-------------|--------|-------|
| CP-{N}-01 | {High/Med/Low} | {Description} | {Open/Fixed} | {Who} |

### Blockers

**Current Blocker**: {Description}
- **Impact**: {What it blocks}
- **Workaround**: {If any}
- **ETA**: {When it will be resolved}

---

## 🔧 Code Changes

### Files Modified

```
{File path 1} - {Brief change}
{File path 2} - {Brief change}
```

### Files Added

```
{File path 1} - {Purpose}
{File path 2} - {Purpose}
```

### Code Review Items

- [ ] Code follows style guide
- [ ] No hardcoded values
- [ ] Proper error handling
- [ ] Documentation updated
- [ ] Tests added

---

## 📊 Metrics Dashboard

### Development Metrics

```
Lines Added: {+XXX}
Lines Removed: {-XXX}
Net Change: {+/−XXX}
Files Changed: {X}
```

### Quality Metrics

```
Test Coverage: {XX}%
Code Review: ✅/❌
Documentation: {XX}%
```

---

## 🎯 Next Steps

### Immediate Next Actions

1. **{Action 1}**
   - Priority: High
   - Owner: {Who}
   - Due: {When}

2. **{Action 2}**
   - Priority: Medium
   - Owner: {Who}
   - Due: {When}

### Path Forward

```
Current Checkpoint (CP-{PHASE}-{NUMBER})
    ↓
{Next Step}
    ↓
Next Checkpoint (CP-{PHASE}-{NUMBER+1})
```

---

## 💾 Git State

### Branch Information

```
Branch: feature/step{N}-{description}
Base Commit: {commit-hash}
Current Commit: {commit-hash}
Commits This Phase: {N}
```

### Tags

```
Current Tag: v1.X.X-step{N}-CP{NUMBER}-{STATUS}
Previous Tag: v1.X.X-step{N}-CP{NUMBER-1}-{STATUS}
Next Tag: v1.X.X-step{N}-CP{NUMBER+1}-{STATUS}
```

### Pending Commits

```bash
# Fill in actual values
Modified: {files}
Staged: {files}
Untracked: {files}
```

---

## 📝 Session History

### Session {N}

**Date**: YYYY-MM-DD
**Duration**: X hours
**Attendee**: {Who}

**Progress**:
- ✅ {What was completed}
- ⚠️ {What was started}

**Decisions**:
- {Decision 1}
- {Decision 2}

**Issues**:
- {Issue found}
- {Resolution}

---

## 📈 Phase Progress

```
Phase {N} Progress:
[████████░░] XX%

Checkpoints Completed: {X}/{Y}
Estimated Time Remaining: {X sessions}
```

---

## 🔗 Related Documentation

- [Project Governance](../PROJECT_GOVERNANCE.md)
- [Phase Plan](../plans/PHASE-{N}.md)
- [Previous Checkpoint](./CP-{PHASE}-{NUMBER-1}.md)
- [Next Checkpoint](./CP-{PHASE}-{NUMBER+1}.md)

---

## 📌 Notes

*(Use this section for any additional notes, observations, or context)*

### Observations

- {Observation 1}
- {Observation 2}

### Lessons Learned

- {What worked}
- {What didn't work}
- {What to do differently}

### Risks Identified

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| {Risk 1} | {High/Med/Low} | {High/Med/Low} | {Strategy} |

---

## ✅ Checkpoint Completion Checklist

Before marking this checkpoint as DONE, verify:

### Functional
- [ ] All tasks completed
- [ ] All tests passing
- [ ] No regressions
- [ ] Edge cases handled

### Quality
- [ ] Code reviewed
- [ ] Documentation updated
- [ ] No TODO comments left
- [ ] No debug prints

### Performance
- [ ] Meets performance requirements
- [ ] No memory leaks
- [ ] CPU usage acceptable
- [ ] Battery impact acceptable

### Process
- [ ] Git history clean
- [ ] Proper commits and tags
- [ ] Checkpoint document updated
- [ ] Next checkpoint planned

---

**Checkpoint Status**: 🟢 ACTIVE / 🟡 TESTING / 🔴 BLOCKED / ✅ DONE
**Completion Date**: YYYY-MM-DD (when done)
**Next Checkpoint**: CP-{PHASE}-{NUMBER+1}

---

**Document Version**: 1.0
**Template Last Updated**: 2025-02-19
