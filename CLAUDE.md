# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an iOS app that demonstrates eye gaze tracking using ARKit's `ARFaceTrackingConfiguration` and the front-facing TrueDepth camera. The app renders a blue circle that follows the user's gaze point on the screen.

**Important**: This app only works on physical iOS devices with a TrueDepth camera (iPhone X or newer). It cannot run in iOS Simulator.

## Building and Running

```bash
# Open the Xcode project
open Eye-Tracker/Eye-Tracker.xcodeproj

# Or build via command line (requires connected device)
cd Eye-Tracker
xcodebuild -project Eye-Tracker.xcodeproj \
           -scheme Eye-Tracker \
           -sdk iphoneos \
           -destination 'id=DEVICE_UDID' \
           build
```

**Requirements**:
- Xcode 12 or later
- iOS device with TrueDepth camera (iPhone X or newer)
- iOS 12.0+

## Architecture

The app uses a SwiftUI + UIKit hybrid architecture to bridge ARKit (UIKit-based) with SwiftUI views.

### Data Flow

```
ContentView (SwiftUI)
    ↓ @Binding
CustomARViewContainer (UIViewRepresentable)
    ↓
CustomARView (ARView, ARSessionDelegate)
    ↓ processes ARFaceAnchor
lookAtPoint (CG Point) → ContentView renders circle
```

### Key Components

| File | Purpose |
|------|---------|
| `ContentView.swift` | Main SwiftUI view, manages state (`eyeGazeActive`, `lookAtPoint`, `isWinking`), renders UI |
| `CustomARViewContainer.swift` | `UIViewRepresentable` bridge between SwiftUI and ARKit. Contains `CustomARView` class |
| `Helper.swift` | Device geometry calculations and coordinate clamping utilities |

### Eye Tracking Algorithm

The core logic in `detectGazePoint()` performs three coordinate transformations:

1. **Extract lookAtPoint** from `ARFaceAnchor` (3D point in face-local space)
2. **Transform to world space**: `faceAnchor.transform * simd_float4(lookAtPoint, 1)`
3. **Transform to screen space**: `simd_inverse(cameraTransform) * lookAtPointInWorld`
4. **Map to 2D screen coordinates** using device-specific scaling in `Helper.swift`

The screen mapping calculation is derived from [virakri/eye-tracking-ios-prototype](https://github.com/virakri/eye-tracking-ios-prototype).

### Disabled Features

The code includes but has commented out or repurposed:
- **Wink detection** (`detectWink`): Uses `.eyeBlinkLeft` and `.eyeBlinkRight` blend shapes
- **Eyebrow raise detection** (`detectEyebrowRaise`): Currently repurposed to set `isWinking` state

The `detectWink()` function is called but its code is effectively bypassed by `detectEyebrowRaise()` overwriting the same state.

## ARKit Configuration

- Uses `ARFaceTrackingConfiguration` for front camera face tracking
- Session runs continuously with `.showAnchorOrigins` debug option
- Delegate method `session(_:didUpdate:)` processes face anchors at ~60 FPS

## State Management

The app uses SwiftUI `@State` with two-way bindings:
- `@Binding var eyeGazeActive`: Toggles tracking on/off
- `@Binding var lookAtPoint: CGPoint?`: Current gaze point (nil when no tracking)
- `@Binding var isWinking: Bool`: Facial gesture state

All ARKit callbacks update state on `DispatchQueue.main.async` for thread safety.

## Known Limitations

From README.md:
- Head movement affects accuracy
- Blinking can interrupt tracking
- Ambient lighting impacts performance
- Glasses/accessories may interfere
- Limited field of view

## Code Conventions

- SwiftUI views use struct pattern
- ARKit wrapper class is embedded in the same file as `UIViewRepresentable`
- No external dependencies beyond ARKit and RealityKit
- Minimal error handling (assumes TrueDepth camera presence)

---

# 🚀 PROJECT GOVERNANCE SYSTEM

## ⚠️ CRITICAL: Project Management Framework

**This project uses a strict governance system for multi-session development.**

**ALWAYS** consult the governance documents before making changes. The system ensures:
- Multi-session continuity
- Progress tracking and checkpoints
- Clear handoff between sessions
- Rollback capabilities
- Long-term maintainability

## 📁 Governance Documentation Structure

```
docs/
├── PROJECT_GOVERNANCE.md          # ⭐ MASTER DOCUMENT - Read this first!
├── QUICK_START.md                 # Quick reference for starting sessions
├── SESSION_TEMPLATE.md            # Template for session documentation
├── checkpoints/
│   ├── CHECKPOINT_TEMPLATE.md     # Template for progress tracking
│   ├── CP-1-01.md                 # Phase 1 checkpoints
│   └── ...
├── sessions/
│   ├── SESSION-2025-02-19.md      # Session logs
│   └── ...
├── progress/
│   └── WEEK-2025-W08.md           # Weekly progress reports
└── device-calibration/
    └── DEVICE_CALIBRATION_TEMPLATE.md
```

## 🎯 Current Project Status (2025-02-19)

**Phase**: Planning Complete ✅
**Next Phase**: Phase 1 - Device Parameter LUT
**Baseline Commit**: `379265d` (Stable - DO NOT BREAK)
**Current Branch**: `main`

### Progress Overview

```
Planning:      [██████████] 100% ✅
Phase 1 LUT:   [░░░░░░░░░░]   0% 🟡 Next
Phase 2 Filter: [░░░░░░░░░░]   0%
Phase 3 Calibration: [░░░░░░░░░░] 0%
Phase 4 Regression: [░░░░░░░░░░] 0%
```

### 4-Step Improvement Plan

**Research-validated approach based on academic papers**

| Phase | Goal | Method | Est. Sessions |
|-------|------|--------|---------------|
| 1 | Device Parameter LUT | Device-specific calibration table | 3-5 |
| 2 | Jitter Reduction | 1 Euro Filter (superior to Kalman/EMA) | 3-5 |
| 3 | Data Collection | 5-point calibration UI (safe, read-only) | 2-3 |
| 4 | Coordinate Correction | Ridge Regression (15-50% error reduction) | 4-6 |

**Total Estimated Sessions**: 12-19

---

## 🔒 MANDATORY WORKFLOW RULES

### 1. BEFORE STARTING ANY WORK

```bash
# Step 1: Read the governance document
cat docs/PROJECT_GOVERNANCE.md

# Step 2: Check current status
git status
git log --oneline -5
git branch

# Step 3: Read last session
cat docs/sessions/SESSION-$(date +%Y-%m-%d).md

# Step 4: Read current checkpoint
cat docs/checkpoints/CP-{PHASE}-{NUMBER}.md
```

### 2. STARTING A NEW SESSION

**REQUIRED**: Create session documentation

```bash
# Create new session file
cp docs/SESSION_TEMPLATE.md docs/sessions/SESSION-$(date +%Y-%m-%d).md

# Fill in:
# - Current phase and branch
# - Goals for this session
# - Context from last session (read "Handoff Notes")
```

### 3. GIT WORKFLOW - STRICT RULES

#### Branch Naming

```
feature/step{N}-{description}

Examples:
feature/step1-device-lut-implementation
feature/step2-one-euro-filter
```

#### Commit Message Format

```
{type}: {short description}

{detailed explanation}

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>

Types: feat, fix, refactor, test, docs, chore, revert
```

#### Tag Naming Convention

```
v{major}.{minor}.{patch}-step{N}-CP{M}-{STATUS}

Examples:
v1.0.0-step1-CP-01-WIP       (Work in Progress)
v1.0.0-step1-CP-01-TESTING   (Ready for Testing)
v1.0.0-step1-CP-01-DONE      (Completed)
```

**ALWAYS** tag checkpoints before pushing.

### 4. PROTECTED CONTENT - DO NOT MODIFY

**STABLE BASELINE** (Commit `379265d`):
- ✅ Core 3D transformation logic in `CustomARViewContainer.swift`
- ✅ Coordinate system transformations
- ✅ ARKit session configuration
- ❌ **NEVER** modify the proven working code without explicit reason

**FAILED APPROACHES** (DO NOT REPEAT):
- ❌ FOV-based projection (commit 2b0d98c) - broke coordinate mapping
- ❌ Kalman filter (commit 41a0aa8) - unstable behavior
- ❌ Rapid iteration without validation (commits 3fd842a-65eca3f)

**VALIDATED CONSTANTS**:
- The `a_ratio` and `b_ratio` in `Helper.swift` are empirically derived
- These "magic numbers" are VALID - DO NOT "optimize" them
- Use device-specific LUT instead of theoretical calculations

### 5. ENDING A SESSION

**REQUIRED** actions:

1. **Update session document**
   - Mark completed tasks
   - Document issues found
   - Fill in "Session End" section
   - Write "Handoff Notes" for next session

2. **Update checkpoint**
   - Mark task progress
   - Record test results
   - Update metrics
   - Set next checkpoint goals

3. **Commit and tag**
   ```bash
   git add .
   git commit -m "feat: description"
   git tag -a v1.0.0-step{N}-CP{M}-{STATUS} -m "Checkpoint"
   git push origin feature/step{N}-{description}
   git push origin v1.0.0-step{N}-CP{M}-{STATUS}
   ```

4. **Update weekly progress**
   ```bash
   # Edit docs/progress/WEEK-YYYY-W{N}.md
   # Add today's progress
   ```

---

## 📋 DOCUMENT UPDATE RESPONSIBILITIES

### When to Update Documents

| Action | Document to Update | Frequency |
|--------|-------------------|-----------|
| Start session | `docs/sessions/SESSION-YYYY-MM-DD.md` | Every session |
| Complete checkpoint | `docs/checkpoints/CP-{N}-{M}.md` | Every checkpoint |
| End of week | `docs/progress/WEEK-YYYY-W{N}.md` | Weekly |
| Phase complete | `docs/PROJECT_GOVERNANCE.md` | Per phase |
| Major decision | Session document + Checkpoint | As needed |

### Claude's Responsibilities

1. **ALWAYS** check `docs/PROJECT_GOVERNANCE.md` before suggesting changes
2. **ALWAYS** update session document when work is done
3. **ALWAYS** create checkpoint when milestone reached
4. **ALWAYS** commit with proper message format
5. **ALWAYS** tag checkpoints before pushing
6. **NEVER** skip documentation "to save time"
7. **NEVER** modify baseline code without explicit justification
8. **NEVER** repeat failed approaches from previous attempts

### Human's Responsibilities

1. Provide access to physical test devices (iPhone/iPad with TrueDepth)
2. Review and approve checkpoints
3. Test on actual hardware
4. Provide feedback on session documentation
5. Raise concerns if governance system not followed

---

## 🔍 QUICK DECISION TREE

```
Need to make a change?
│
├─ Is it a new feature?
│  └─ Create feature branch: feature/step{N}-{description}
│     Update checkpoint: CP-{N}-{M}
│
├─ Is it a bug fix?
│  └─ Create fix branch: fix/step{N}-{description}
│     Document in session
│
├─ Does it modify baseline code (commit 379265d)?
│  └─ ⚠️ STOP - Read PROJECT_GOVERNANCE.md first
│     Is there explicit approval?
│     ├─ Yes → Proceed with caution
│     └─ No → DO NOT MODIFY
│
└─ Does it repeat a failed approach?
   └─ ⚠️ STOP - Read docs/PROJECT_GOVERNANCE.md → "Failed Attempts"
      Is it validated as safe?
      ├─ Yes → Proceed
      └─ No → DO NOT REPEAT
```

---

## 🎯 PHASE EXIT CRITERIA

### Phase 1: Device LUT
- ✅ Tested on 3+ different devices
- ✅ Center accuracy < 20px
- ✅ Edge clamp working correctly
- ✅ No crashes on unknown devices

### Phase 2: 1 Euro Filter
- ✅ Static jitter < 5px (std dev)
- ✅ Motion latency < 100ms
- ✅ CPU impact < 5%
- ✅ Subjective smoothness: Good

### Phase 3: Calibration UI
- ✅ 5 points clearly distinguishable
- ✅ Data export working
- ✅ No coordinate modifications (read-only)
- ✅ User flow tested

### Phase 4: Ridge Regression
- ✅ Average error < 10px
- ✅ Edge accuracy improved
- ✅ No overfitting
- ✅ Calibration time < 30s

---

## 📚 KEY REFERENCE DOCUMENTS

**Always consult these in order**:

1. **`docs/PROJECT_GOVERNANCE.md`** - Master governance document
   - Complete device LUT with all iPhone/iPad models
   - Git workflow strategy
   - Rollback procedures
   - Multi-session handoff process

2. **`docs/QUICK_START.md`** - Quick reference
   - Session startup checklist
   - Common commands
   - Troubleshooting

3. **Last Session Document** - Context continuity
   - What was done
   - What needs to be done
   - Handoff notes

4. **Current Checkpoint** - Progress tracking
   - Current status
   - Test results
   - Next steps

---

## 🔔 REMINDERS FOR CLAUDE

### Before Any Action

- [ ] Have I read `docs/PROJECT_GOVERNANCE.md`?
- [ ] Have I read the last session document?
- [ ] Have I checked the current checkpoint?
- [ ] Is this on a feature branch (not main)?
- [ ] Will this break the baseline?
- [ ] Is this repeating a failed approach?

### During Implementation

- [ ] Am I following the git workflow?
- [ ] Am I documenting my progress?
- [ ] Am I testing on real devices?
- [ ] Am I updating the checkpoint?

### After Completion

- [ ] Did I update the session document?
- [ ] Did I create a checkpoint?
- [ ] Did I commit with proper format?
- [ ] Did I tag the checkpoint?
- [ ] Did I push to remote?
- [ ] Did I update weekly progress?

---

## 🆘 EMERGENCY PROCEDURES

### If Something Breaks

```bash
# 1. Don't panic
# 2. Check last known good state
git log --oneline -10

# 3. Rollback to last checkpoint
git checkout v1.0.0-step{N}-CP{M}-{STATUS}

# 4. Create emergency fix branch
git checkout -b hotfix/emergency-fix-{issue}

# 5. Fix and document
# 6. Update session document with what happened
```

### If Lost Context

```bash
# Read last session handoff notes
cat docs/sessions/SESSION-YYYY-MM-DD.md | grep -A 20 "Handoff"

# Read current checkpoint
cat docs/checkpoints/CP-{N}-{M}.md

# Check phase goals
cat docs/PROJECT_GOVERNANCE.md | grep -A 30 "Phase {N}"
```

---

## 📊 PROJECT METRICS TO TRACK

### Development Metrics
- Sessions per phase
- Hours per session
- Commits per session
- Files changed per checkpoint

### Quality Metrics
- Test coverage per phase
- Devices tested
- Accuracy improvements
- Performance impact

### Progress Metrics
- Checkpoints completed
- Exit criteria met
- Blockers resolved
- Risks mitigated

---

## 🎓 LEARNINGS FROM FAILED ATTEMPTS

### What NOT To Do

1. **Do NOT "optimize" mystery constants**
   - The `a_ratio` and `b_ratio` are empirically derived
   - They work because they're calibrated to real devices
   - Theoretical FOV calculations failed (commit 2b0d98c)

2. **Do NOT use Kalman filter for gaze tracking**
   - Proven unstable (commit 41a0aa8)
   - Use 1 Euro Filter instead (validated by research)

3. **Do NOT iterate without validation**
   - 9 commits in ~1 hour led to complete failure
   - Each step must be verified independently
   - Use checkpoint system

4. **Do NOT modify baseline without reason**
   - Commit `379265d` is proven stable
   - Any change needs explicit justification
   - Test thoroughly before modifying

### What TO Do

1. **Use device-specific calibration**
   - LUT approach is validated
   - Supports all iPhone/iPad models
   - Maintains stability

2. **Use researched algorithms**
   - 1 Euro Filter: Academic validation
   - Ridge Regression: 15-50% improvement
   - Evidence-based decisions

3. **Follow governance system**
   - Session handoff prevents context loss
   - Checkpoints enable rollback
   - Documentation ensures continuity

4. **Test on real devices**
   - No simulator for TrueDepth features
   - Multi-device testing required
   - Document calibration results

---

## 🔬 RESEARCH VALIDATION

### Algorithms Validated by Research

**1 Euro Filter**:
- Paper: Casiez et al. (2012) "1€ filter: a simple speed-based low-pass filter for noisy input in interactive systems"
- Source: https://hal.science/hal-01114440v2/document
- Demo: http://www.lifl.fr/~casiez/1euro/InteractiveDemo/
- Superior to: Kalman filter, simple EMA
- Recommended params: minCutoff=1.0, beta=0.007

**Ridge Regression**:
- Multiple academic papers show 15-50% error reduction
- Better than: Polynomial regression (prevents overfitting)
- Implementation: Apple Accelerate framework
- Recommended params: lambda=1.0, polynomial order=2-3

**Device LUT Approach**:
- Validated by: Failed FOV projection (commit 2b0d98c)
- Superior to: Theoretical calculations
- Reason: Empirical constants include unknown factors

---

## 📞 GETTING HELP

### Context Lost?

1. Read last session: `docs/sessions/SESSION-*.md` → "Handoff Notes"
2. Read checkpoint: `docs/checkpoints/CP-*.md`
3. Read governance: `docs/PROJECT_GOVERNANCE.md`
4. Read quick start: `docs/QUICK_START.md`

### Something Not Working?

1. Check troubleshooting section in `docs/PROJECT_GOVERNANCE.md`
2. Review failed attempts in `docs/PROJECT_GOVERNANCE.md`
3. Check rollback procedures
4. Create emergency fix branch

### Need to Make a Decision?

1. Consult decision tree above
2. Check if it modifies baseline
3. Check if it repeats failed approach
4. Document decision in session file

---

## 📈 SUCCESS CRITERIA

### Project Success

- ✅ All 4 phases complete
- ✅ Multi-device compatibility verified
- ✅ Jitter reduced to < 5px
- ✅ Average error < 10px
- ✅ Calibration time < 30s
- ✅ No regressions from baseline

### Session Success

- ✅ Session document completed
- ✅ Checkpoint updated
- ✅ Code committed and tagged
- ✅ Handoff notes written
- ✅ Progress tracked

---

**END OF GOVERNANCE SECTION**

**This governance system is MANDATORY. Always follow it.**

**Last Updated**: 2025-02-19
**Governance Version**: 1.0
