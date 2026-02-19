# AR Eye Tracker - Project Governance Framework

**Document Version**: 1.0.0
**Last Updated**: 2025-02-19
**Status**: Active

---

## 📋 Table of Contents

1. [Project Overview](#project-overview)
2. [Git Workflow Strategy](#git-workflow-strategy)
3. [Version Control Policy](#version-control-policy)
4. [Device Lookup Table (LUT)](#device-lookup-table-lut)
5. [Development Phases](#development-phases)
6. [Checkpoint System](#checkpoint-system)
7. [Progress Tracking](#progress-tracking)
8. [Code Review Standards](#code-review-standards)
9. [Rollback Procedures](#rollback-procedures)
10. [Multi-Session Handoff](#multi-session-handoff)

---

## Project Overview

### Project Goals

| Phase | Goal | Success Criteria | Estimated Duration |
|-------|------|------------------|-------------------|
| 1 | Device Parameter LUT | Multi-device compatibility | 3-5 sessions |
| 2 | 1 Euro Filter | <5px jitter, <100ms latency | 3-5 sessions |
| 3 | 5-Point Calibration | Data collection validated | 2-3 sessions |
| 4 | Ridge Regression | <10px average error | 4-6 sessions |

### Current Status

```
Branch: main (stable baseline)
Commit: 379265d (EyeTracking functionality added)
Last Verified: 2025-02-19
Status: ✅ Production Ready
```

---

## Git Workflow Strategy

### Branch Structure

```
main (protected)
├── develop (integration)
│   ├── feature-step1-device-lut
│   ├── feature-step2-one-euro-filter
│   ├── feature-step3-calibration-ui
│   └── feature-step4-ridge-regression
├── release/v1.1.0
└── hotfix/* (emergency fixes)
```

### Branch Naming Convention

```
feature/step{N}-{short-description}
Example: feature/step1-device-lut-implementation
```

### Commit Message Format

```
{type}: {short description}

{detailed explanation}

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>

Types:
- feat:     New feature
- fix:      Bug fix
- refactor: Code refactoring
- test:     Adding tests
- docs:     Documentation only
- chore:    Build/config changes
- revert:   Revert previous commit
```

### Git Tag Strategy

```
Format: v{major}.{minor}.{patch}-step{N}-{status}

Examples:
- v1.0.0-step1-WIP       (Work in Progress)
- v1.0.0-step1-TESTING   (Ready for Testing)
- v1.0.0-step1-DONE      (Completed)
- v1.1.0-step2-WIP       (Next step in progress)
```

---

## Version Control Policy

### Semantic Versioning

```
MAJOR.MINOR.PATCH

MAJOR:   Incompatible API changes
MINOR:   New functionality (backwards compatible)
PATCH:   Bug fixes (backwards compatible)

Examples:
- v1.0.0: Initial stable release
- v1.1.0: Device LUT added
- v1.2.0: 1 Euro Filter added
- v1.3.0: Calibration UI added
- v1.4.0: Ridge Regression added
- v1.4.1: Bug fix for regression
```

### Protected Branches

```
main:      Requires PR + 1 approval
develop:   Requires PR + 1 approval
release/*: Requires PR + 1 approval
```

### Mandatory CI Checks

Before merging to `main` or `develop`:
- ✅ Builds without errors
- ✅ Passes all tests
- ✅ Code coverage > 80%
- ✅ No console warnings
- ✅ Runs on physical device

---

## Device Lookup Table (LUT)

### Complete Device Matrix

#### iPhone Models (TrueDepth Camera Required)

```swift
// Complete LUT for all iPhone models with TrueDepth camera
struct DeviceLUT {
    static let devices: [String: DeviceParameters] = [
        // ===== iPhone X Series (2017) =====
        "iPhone10,3": DeviceParameters(   // iPhone X
            name: "iPhone X",
            screenSize: CGSize(width: 375, height: 812),  // Points
            resolution: CGSize(width: 1125, height: 2436), // Pixels
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone10,6": DeviceParameters(   // iPhone X
            name: "iPhone X",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone XS Series (2018) =====
        "iPhone11,2": DeviceParameters(    // iPhone XS
            name: "iPhone XS",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        "iPhone11,4": DeviceParameters(    // iPhone XS Max
            name: "iPhone XS Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone11,6": DeviceParameters(    // iPhone XS Max
            name: "iPhone XS Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        "iPhone11,8": DeviceParameters(    // iPhone XR
            name: "iPhone XR",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 828, height: 1792),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 326,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 11 Series (2019) =====
        "iPhone12,1": DeviceParameters(    // iPhone 11
            name: "iPhone 11",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 828, height: 1792),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 326,
            safeAreaBottom: 34.0
        ),

        "iPhone12,3": DeviceParameters(    // iPhone 11 Pro
            name: "iPhone 11 Pro",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        "iPhone12,5": DeviceParameters(    // iPhone 11 Pro Max
            name: "iPhone 11 Pro Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 12 Series (2020) =====
        "iPhone13,2": DeviceParameters(    // iPhone 12
            name: "iPhone 12",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone13,3": DeviceParameters(    // iPhone 12 Pro
            name: "iPhone 12 Pro",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone13,4": DeviceParameters(    // iPhone 12 Pro Max
            name: "iPhone 12 Pro Max",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone14,5": DeviceParameters(    // iPhone 12 mini
            name: "iPhone 12 mini",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1080, height: 2340),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 13 Series (2021) =====
        "iPhone14,4": DeviceParameters(    // iPhone 13 mini
            name: "iPhone 13 mini",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1080, height: 2340),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone14,7": DeviceParameters(    // iPhone 13
            name: "iPhone 13",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone14,2": DeviceParameters(    // iPhone 13 Pro
            name: "iPhone 13 Pro",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone14,3": DeviceParameters(    // iPhone 13 Pro Max
            name: "iPhone 13 Pro Max",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 14 Series (2022) =====
        "iPhone14,8": DeviceParameters(    // iPhone 14 Plus
            name: "iPhone 14 Plus",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone15,2": DeviceParameters(    // iPhone 14 Pro
            name: "iPhone 14 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone15,3": DeviceParameters(    // iPhone 14 Pro Max
            name: "iPhone 14 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 15 Series (2023) =====
        "iPhone15,4": DeviceParameters(    // iPhone 15
            name: "iPhone 15",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone15,5": DeviceParameters(    // iPhone 15 Plus
            name: "iPhone 15 Plus",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone16,1": DeviceParameters(    // iPhone 15 Pro
            name: "iPhone 15 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone16,2": DeviceParameters(    // iPhone 15 Pro Max
            name: "iPhone 15 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 16 Series (2024) =====
        "iPhone17,3": DeviceParameters(    // iPhone 16
            name: "iPhone 16",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone17,4": DeviceParameters(    // iPhone 16 Plus
            name: "iPhone 16 Plus",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone17,1": DeviceParameters(    // iPhone 16 Pro
            name: "iPhone 16 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone17,2": DeviceParameters(    // iPhone 16 Pro Max
            name: "iPhone 16 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone17,5": DeviceParameters(    // iPhone 16e
            name: "iPhone 16e",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 17 Series (2025) =====
        "iPhone18,3": DeviceParameters(    // iPhone 17
            name: "iPhone 17",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone18,4": DeviceParameters(    // iPhone 17 Air
            name: "iPhone 17 Air",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone18,1": DeviceParameters(    // iPhone 17 Pro
            name: "iPhone 17 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        "iPhone18,2": DeviceParameters(    // iPhone 17 Pro Max
            name: "iPhone 17 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== Default fallback =====
        "default": DeviceParameters(
            name: "Unknown Device",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        )
    ]
}
```

#### iPad Models (TrueDepth Camera - Pro Models Only)

```swift
struct iPadDeviceLUT {
    static let devices: [String: DeviceParameters] = [
        // ===== iPad Pro 12.9" =====
        "iPad8,11": DeviceParameters(     // iPad Pro 12.9" (2020)
            name: "iPad Pro 12.9\" (2020)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad13,18": DeviceParameters(    // iPad Pro 12.9" (2021 M2)
            name: "iPad Pro 12.9\" (2021)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad14,5": DeviceParameters(     // iPad Pro 12.9" (2022 M2)
            name: "iPad Pro 12.9\" (2022)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),

        // ===== iPad Pro 11" =====
        "iPad8,9": DeviceParameters(      // iPad Pro 11" (2020)
            name: "iPad Pro 11\" (2020)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad13,4": DeviceParameters(     // iPad Pro 11" (2021 M1)
            name: "iPad Pro 11\" (2021)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad14,3": DeviceParameters(     // iPad Pro 11" (2022 M2)
            name: "iPad Pro 11\" (2022)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),

        // ===== iPad Pro 13" (2024 M4) =====
        "iPad16,6": DeviceParameters(     // iPad Pro 13" M4
            name: "iPad Pro 13\" (2024 M4)",
            screenSize: CGSize(width: 1032, height: 1376),
            resolution: CGSize(width: 2064, height: 2752),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),

        // ===== iPad Pro 11" (2024 M4) =====
        "iPad16,1": DeviceParameters(     // iPad Pro 11" M4
            name: "iPad Pro 11\" (2024 M4)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        )
    ]
}
```

#### Data Structure

```swift
struct DeviceParameters {
    let name: String
    let screenSize: CGSize       // Screen size in points
    let resolution: CGSize       // Screen resolution in pixels
    let a_ratio: Double          // Projection ratio A
    let b_ratio: Double          // Projection ratio B
    let ppi: Int                 // Pixels per inch
    let safeAreaBottom: CGFloat  // Safe area bottom inset
}
```

---

## Development Phases

### Phase 1: Device Parameter LUT

**Objective**: Establish device-specific calibration parameters

**Tasks**:
- [ ] Create `DeviceLUT.swift` with all device identifiers
- [ ] Implement device detection logic
- [ ] Add calibration mode for testing devices
- [ ] Document parameter tuning process
- [ ] Create calibration testing guide

**Exit Criteria**:
- ✅ Tested on minimum 3 different devices
- ✅ Center accuracy < 20px
- ✅ Edge clamp working correctly
- ✅ No crashes on unknown devices

**Estimated Sessions**: 3-5

### Phase 2: 1 Euro Filter

**Objective**: Implement adaptive filtering for jitter reduction

**Tasks**:
- [ ] Create `OneEuroFilter.swift`
- [ ] Implement 2D filter for gaze points
- [ ] Add parameter tuning UI (debug only)
- [ ] Performance benchmarking
- [ ] A/B testing against EMA

**Exit Criteria**:
- ✅ Static jitter < 5px (std)
- ✅ Motion latency < 100ms
- ✅ CPU impact < 5%
- ✅ Subjective smoothness: Good

**Estimated Sessions**: 3-5

### Phase 3: 5-Point Calibration

**Objective**: Implement safe data collection system

**Tasks**:
- [ ] Recreate `CalibrationView.swift`
- [ ] Implement data collector
- [ ] Add validation logic
- [ ] Create data export function
- [ ] UX improvements

**Exit Criteria**:
- ✅ 5 points clearly distinguishable
- ✅ Data export working
- ✅ No coordinate modifications
- ✅ User flow tested

**Estimated Sessions**: 2-3

### Phase 4: Ridge Regression

**Objective**: Implement nonlinear coordinate correction

**Tasks**:
- [ ] Create `RidgeRegressionCalibrator.swift`
- [ ] Implement Accelerate matrix solver
- [ ] Add cross-validation
- [ ] Integrate with calibration flow
- [ ] End-to-end testing

**Exit Criteria**:
- ✅ Average error < 10px
- ✅ Edge accuracy improved
- ✅ No overfitting
- ✅ Calibration time < 30s

**Estimated Sessions**: 4-6

---

## Checkpoint System

### Checkpoint Types

```
CP-{PHASE}-{NUMBER}-{STATUS}

Examples:
- CP-1-01-START    (Phase 1, Checkpoint 1, Started)
- CP-1-02-TESTING  (Phase 1, Checkpoint 2, Testing)
- CP-1-03-DONE     (Phase 1, Checkpoint 3, Completed)
```

### Checkpoint Template

Create a file for each checkpoint: `docs/checkpoints/CP-{PHASE}-{NUMBER}.md`

```markdown
# Checkpoint CP-1-01

**Phase**: 1 - Device LUT
**Number**: 01
**Status**: IN_PROGRESS
**Created**: 2025-02-19
**Last Updated**: 2025-02-19

## Objectives

- [ ] Implement device detection
- [ ] Create device LUT structure
- [ ] Test on iPhone 14 Pro

## Progress

| Task | Status | Notes |
|------|--------|-------|
| Device detection | ✅ | Using utsname |
| LUT structure | ⚠️ | Partially complete |
| Testing | ❌ | Not started |

## Current Issues

- Issue #1: Need to calibrate parameters for iPhone 14 Pro
- Issue #2: iPad Pro parameters unknown

## Next Steps

1. Calibrate iPhone 14 Pro parameters
2. Add iPad Pro to LUT
3. Test on multiple devices

## Session Notes

**Session 1 (2025-02-19)**:
- Created initial LUT structure
- Added device detection code
- Next session: parameter calibration

## Git State

```
Branch: feature/step1-device-lut
Commit: abc123d
Tag: v1.0.0-step1-WIP
```
```

---

## Progress Tracking

### Weekly Progress Template

Create `docs/progress/WEEK-{YEAR}-W{NUMBER}.md`

```markdown
# Weekly Progress - 2025 Week 8

**Date Range**: 2025-02-17 to 2025-02-23
**Overall Status**: 🟢 On Track

## Phase 1: Device LUT

| Day | Progress | Blockers | Next Session |
|-----|----------|----------|--------------|
| Mon | ⚠️ 20%   | None     | Implement detection |
| Tue | ✅ 40%   | None     | Add device parameters |
| Wed | ❌ 40%   | No device available | Need test device |

## Cumulative Progress

```
Phase 1: [████░░░░░░] 40%
Phase 2: [░░░░░░░░░░] 0%
Phase 3: [░░░░░░░░░░] 0%
Phase 4: [░░░░░░░░░░] 0%
```

## Blockers and Risks

| Risk | Severity | Mitigation | Owner |
|------|----------|------------|-------|
| No test devices | High | Borrow from team | Ray |
| API changes | Low | Monitor updates | Claude |

## Next Week Goals

- Complete Phase 1 LUT implementation
- Start Phase 2 research
- Prepare 1 Euro Filter prototype
```

---

## Code Review Standards

### Review Checklist

Before merging to `develop`:

```markdown
## Code Review Checklist

### Functionality
- [ ] Feature works as specified
- [ ] No regressions in existing features
- [ ] Edge cases handled

### Code Quality
- [ ] Follows Swift style guide
- [ ] No hardcoded values (use constants)
- [ ] Proper error handling
- [ ] No commented-out code

### Performance
- [ ] No memory leaks
- [ ] CPU usage acceptable
- [ ] No main thread blocking

### Testing
- [ ] Tested on physical device
- [ ] Multiple device types verified
- [ ] Edge cases tested

### Documentation
- [ ] Code is self-documenting
- [ ] Complex logic has comments
- [ ] Updated relevant docs

### Git
- [ ] Commit messages follow format
- [ ] PR description is clear
- [ ] No merge conflicts
```

---

## Rollback Procedures

### Emergency Rollback

```bash
# If something breaks critically

# 1. Identify last known good state
git log --oneline -10

# 2. Create emergency branch from stable commit
git checkout -b hotfix/emergency-fix <stable-commit-hash>

# 3. Hotfix the issue
git commit -am "fix: emergency fix for critical bug"

# 4. Merge back to main
git checkout main
git merge hotfix/emergency-fix

# 5. Tag the hotfix
git tag -a v1.X.X-hotfix -m "Emergency hotfix"
```

### Phase Rollback

```bash
# If a phase needs to be abandoned

# 1. Document why it failed
echo "Phase failed: reason" >> docs/failed-phases.md

# 2. Create tag for reference
git tag -a v1.0.0-phase{N}-FAILED -m "Phase N failed: reason"

# 3. Revert to last stable
git checkout main
git branch -D feature/step{N}-*

# 4. Start over with new branch
git checkout -b feature/step{N}-retry
```

---

## Multi-Session Handoff

### Session Start Template

At the start of each session, copy and update:

```markdown
# Session Start: {DATE}

**Context**:
- Current Phase: {N}
- Current Branch: {branch-name}
- Last Commit: {commit-hash}
- Last Task: {what was done last}

**Goals for This Session**:
1. {Goal 1}
2. {Goal 2}
3. {Goal 3}

**Known Issues**:
- {Issue 1}
- {Issue 2}

**Before Starting**:
1. Pull latest changes
2. Check git status
3. Review last checkpoint
```

### Session End Template

At the end of each session, fill out:

```markdown
# Session End: {DATE}

**Work Completed**:
- ✅ {Task 1 completed}
- ✅ {Task 2 completed}
- ⚠️ {Task 3 partially done}

**Work in Progress**:
- {Partial work 1}
- {Partial work 2}

**Issues Found**:
- {Issue discovered}
- {Possible solution}

**Next Session Goals**:
1. {Next task 1}
2. {Next task 2}

**Git State**:
```bash
Branch: {branch-name}
Status: {Modified files}
Committed: {Yes/No}
```

**Checkpoint Updated**: CP-{PHASE}-{NUMBER}
```

---

## Document Maintenance

### Update Schedule

| Document | Update Frequency | Owner |
|----------|------------------|-------|
| PROJECT_GOVERNANCE.md | Per phase | Claude |
| CP-*-*.md | Per checkpoint | Session lead |
| WEEK-*.md | Weekly | Project lead |
| DEVICE_LUT.md | Per device tested | Team |

### Version History

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0.0 | 2025-02-19 | Initial version | Claude Sonnet 4.5 |

---

## Appendix

### Quick Reference

```bash
# Create new feature branch
git checkout -b feature/step{N}-{description}

# Create checkpoint
git tag -a v1.0.0-step{N}-CP{M} -m "Checkpoint {M}"

# List checkpoints
git tag -l "v1.0.0-step{N}-*"

# Checkout checkpoint
git checkout v1.0.0-step{N}-CP{M}

# Compare with stable
git diff main...feature/step{N}-*

# View session history
git log --oneline --graph --all
```

### Device Calibration Sheet

```
Device: _____________  Model: _____________  Date: _____________

Initial Parameters:
  a_ratio: _____
  b_ratio: _____

Test Results:
  Center X error: _____ px
  Center Y error: _____ px
  Edge clamp: ✅ / ❌

Adjusted Parameters:
  a_ratio: _____
  b_ratio: _____

Verification:
  Test 1: ✅ / ❌
  Test 2: ✅ / ❌
  Test 3: ✅ / ❌

Approved by: _________
```

---

**END OF DOCUMENT**
