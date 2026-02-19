# Quick Start Guide

**AR Eye Tracker Project Governance System**

---

## 🚀 Starting a New Session

### Step 1: Create Session File

```bash
# Navigate to sessions directory
cd docs/sessions/

# Create new session file from template
cp ../SESSION_TEMPLATE.md SESSION-$(date +%Y-%m-%d).md
```

### Step 2: Fill in Session Start

Open the session file and fill in:
- Date and session number
- Current phase and branch
- Goals for this session
- Known issues

### Step 3: Update Checkpoint

```bash
# Navigate to checkpoints
cd docs/checkpoints/

# Create or update checkpoint file
cp CHECKPOINT_TEMPLATE.md CP-{PHASE}-{NUMBER}.md
```

### Step 4: Start Working

```bash
# Go to project root
cd ../../

# Pull latest changes
git pull origin main

# Create feature branch (if needed)
git checkout -b feature/step{N}-{description}

# Start coding
```

---

## 📊 Check Your Progress

### View Project Status

```bash
# Show current phase and progress
cat docs/PROJECT_GOVERNANCE.md | grep -A 5 "Current Status"

# View latest checkpoint
ls -lt docs/checkpoints/ | head -5

# View current week progress
cat docs/progress/WEEK-$(date +%Y)-W$(date +%U).md
```

### Git Status Quick Check

```bash
# Show branch and status
git status

# Show recent commits
git log --oneline -5

# Show current tags
git tag -l "v1.0.0-*" | tail -5
```

---

## 🏁 Ending a Session

### Step 1: Complete Session End Section

Fill in the Session End section in your session file:
- Work completed
- Issues found
- Next session goals

### Step 2: Update Checkpoint

Update the checkpoint file:
- Mark completed tasks
- Add new findings
- Update metrics

### Step 3: Commit and Tag

```bash
# Stage changes
git add .

# Commit with proper message
git commit -m "feat: {description}

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>"

# Create checkpoint tag
git tag -a v1.0.0-step{N}-CP{M}-{STATUS} -m "Checkpoint {M}: {description}"

# Push to remote
git push origin feature/step{N}-{description}
git push origin v1.0.0-step{N}-CP{M}-{STATUS}
```

### Step 4: Update Progress

```bash
# Update weekly progress
cd docs/progress/
vim WEEK-$(date +%Y)-W$(date +%U).md
```

---

## 📋 Project Structure

```
AR-Eye-Tracker/
├── docs/
│   ├── PROJECT_GOVERNANCE.md          # Main governance document
│   ├── SESSION_TEMPLATE.md             # Session template
│   ├── QUICK_START.md                  # This file
│   ├── checkpoints/
│   │   ├── CHECKPOINT_TEMPLATE.md     # Checkpoint template
│   │   ├── CP-1-01.md                  # Phase 1, Checkpoint 1
│   │   ├── CP-1-02.md                  # Phase 1, Checkpoint 2
│   │   └── ...
│   ├── sessions/
│   │   ├── SESSION-2025-02-19.md      # Session 1
│   │   ├── SESSION-2025-02-20.md      # Session 2
│   │   └── ...
│   ├── progress/
│   │   ├── WEEK-2025-W08.md           # Week 8 progress
│   │   └── ...
│   └── device-calibration/
│       ├── DEVICE_CALIBRATION_TEMPLATE.md
│       ├── iPhone15,2-2025-02-19.md    # iPhone 14 Pro calibration
│       └── ...
├── Eye-Tracker/
│   └── Eye-Tracker/
│       ├── ContentView.swift
│       ├── CustomARViewContainer.swift
│       ├── Helper.swift
│       └── ...
└── README.md
```

---

## 🔧 Common Commands

### Git Workflow

```bash
# Start new phase
git checkout main
git pull origin main
git checkout -b feature/step{N}-{description}

# Work on feature
git add .
git commit -m "feat: description"
git push origin feature/step{N}-{description}

# Create checkpoint
git tag -a v1.0.0-step{N}-CP{M}-{STATUS} -m "Checkpoint"
git push origin v1.0.0-step{N}-CP{M}-{STATUS}

# View checkpoint history
git log --oneline --decorate --graph
```

### Phase Progress

```bash
# Phase 1: Device LUT
feature/step1-device-lut-implementation

# Phase 2: 1 Euro Filter
feature/step2-one-euro-filter

# Phase 3: Calibration UI
feature/step3-calibration-data-collection

# Phase 4: Ridge Regression
feature/step4-ridge-regression
```

---

## 📝 Document Templates

### Commit Message

```
{type}: {short description}

{detailed explanation}

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code refactoring
- `test`: Adding tests
- `docs`: Documentation only
- `chore`: Build/config changes

### Tag Naming

```
v{major}.{minor}.{patch}-step{N}-{STATUS}

Examples:
v1.0.0-step1-WIP       (Work in Progress)
v1.0.0-step1-TESTING   (Ready for Testing)
v1.0.0-step1-DONE      (Completed)
```

### Checkpoint Naming

```
CP-{PHASE}-{NUMBER}

Examples:
CP-1-01    (Phase 1, Checkpoint 1)
CP-2-05    (Phase 2, Checkpoint 5)
```

---

## 🎯 Phase Quick Reference

### Phase 1: Device LUT

**Goal**: Multi-device compatibility
**Exit Criteria**:
- ✅ 3+ devices tested
- ✅ Center error < 20px
- ✅ Edge clamp working

**Branch**: `feature/step1-device-lut-implementation`

### Phase 2: 1 Euro Filter

**Goal**: Jitter reduction
**Exit Criteria**:
- ✅ Static jitter < 5px
- ✅ Motion latency < 100ms

**Branch**: `feature/step2-one-euro-filter`

### Phase 3: Calibration UI

**Goal**: Data collection
**Exit Criteria**:
- ✅ 5 points distinguishable
- ✅ Data export working

**Branch**: `feature/step3-calibration-data-collection`

### Phase 4: Ridge Regression

**Goal**: Coordinate correction
**Exit Criteria**:
- ✅ Average error < 10px
- ✅ Edge accuracy improved

**Branch**: `feature/step4-ridge-regression`

---

## 🆘 Troubleshooting

### Something Broke?

```bash
# Check last known good state
git log --oneline -10

# Revert to last checkpoint
git checkout v1.0.0-step{N}-CP{M}-{STATUS}

# Create emergency fix branch
git checkout -b hotfix/emergency-fix
```

### Lost Context?

```bash
# Read last session
cat docs/sessions/SESSION-$(date +%Y-%m-%d).md

# Read current checkpoint
cat docs/checkpoints/CP-{PHASE}-{NUMBER}.md

# Check phase plan
cat docs/PROJECT_GOVERNANCE.md | grep -A 20 "Phase {N}"
```

### Don't Know What To Do?

1. Check current checkpoint
2. Read last session notes
3. Review phase goals
4. Check next steps in checkpoint

---

## 📞 Getting Help

### Resources

- **Project Governance**: `docs/PROJECT_GOVERNANCE.md`
- **Session Template**: `docs/SESSION_TEMPLATE.md`
- **Checkpoint Template**: `docs/checkpoints/CHECKPOINT_TEMPLATE.md`

### Session Handoff

When starting a new session:
1. Read the previous session's "Session End" section
2. Check the "Handoff Notes"
3. Review the current checkpoint status
4. Update the new session's "Session Start" section

---

## ✅ Session Checklist

Before starting a session:
- [ ] Read last session notes
- [ ] Check current checkpoint
- [ ] Pull latest changes
- [ ] Create session file

During a session:
- [ ] Log progress in session file
- [ ] Update checkpoint as needed
- [ ] Commit frequently with clear messages

After a session:
- [ ] Complete session end section
- [ ] Update checkpoint
- [ ] Commit and tag
- [ ] Update weekly progress

---

## 📊 Progress Dashboard

### Overall Project Status

```
Phase 1: [░░░░░░░░░░] 0%   (Device LUT)
Phase 2: [░░░░░░░░░░] 0%   (1 Euro Filter)
Phase 3: [░░░░░░░░░░] 0%   (Calibration UI)
Phase 4: [░░░░░░░░░░] 0%   (Ridge Regression)

Total: [░░░░░░░░░░] 0%
```

### Current Focus

**Active Phase**: {N}
**Active Branch**: `feature/step{N}-{description}`
**Current Checkpoint**: `CP-{N}-{M}`
**Status**: {IN_PROGRESS/TESTING/DONE}

---

**Quick Start Guide v1.0**
**Last Updated**: 2025-02-19

For detailed information, see [PROJECT_GOVERNANCE.md](./PROJECT_GOVERNANCE.md)
