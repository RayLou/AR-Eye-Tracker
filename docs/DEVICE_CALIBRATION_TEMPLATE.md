# Device Calibration Record

**File**: `docs/device-calibration/{DEVICE-MODEL}-{DATE}.md`

---

## Device Information

| Field | Value |
|-------|-------|
| **Device Model** | {e.g., iPhone 14 Pro} |
| **Device Identifier** | {e.g., iPhone15,2} |
| **Model Number** | {e.g., A2892} |
| **Screen Size** | {e.g., 393 x 852 points} |
| **Resolution** | {e.g., 1179 x 2556 pixels} |
| **PPI** | {e.g., 460} |
| **iOS Version** | {e.g., iOS 17.2} |
| **TrueDepth Camera** | ✅ / ❌ |
| **Calibration Date** | YYYY-MM-DD |
| **Calibrated By** | {Name} |

---

## Initial Parameters (Starting Point)

```swift
a_ratio: {initial value, e.g., 39.62}
b_ratio: {initial value, e.g., 39.30}
```

**Source**: {Where these values came from}

---

## Calibration Process

### Test Setup

- **Lighting Conditions**: {Indoor/Outdoor/Specific}
- **Device Orientation**: {Portrait/Landscape}
- **User Distance**: {e.g., 30cm from device}
- **Test Duration**: {e.g., 5 minutes}

### Calibration Tests

#### Test 1: Center Point Accuracy

**Target**: Screen center ({width/2}, {height/2})

| Trial | X Error (px) | Y Error (px) | Distance Error (px) | Notes |
|-------|--------------|--------------|---------------------|-------|
| 1 | {X} | {Y} | {Dist} | {Notes} |
| 2 | {X} | {Y} | {Dist} | {Notes} |
| 3 | {X} | {Y} | {Dist} | {Notes} |
| 4 | {X} | {Y} | {Dist} | {Notes} |
| 5 | {X} | {Y} | {Dist} | {Notes} |

**Average Error**: {XX} px
**Std Dev**: {XX} px

**Status**: ✅ PASS / ❌ FAIL / ⚠️ MARGINAL

---

#### Test 2: Edge Clamping

**Test**: Look at screen edges

| Edge | Clamp Working | Max X (px) | Max Y (px) | Notes |
|------|---------------|------------|------------|-------|
| Top | ✅/❌ | {X} | {Y} | {Notes} |
| Bottom | ✅/❌ | {X} | {Y} | {Notes} |
| Left | ✅/❌ | {X} | {Y} | {Notes} |
| Right | ✅/❌ | {X} | {Y} | {Notes} |

**Status**: ✅ ALL PASS / ⚠️ SOME FAIL / ❌ MAJOR ISSUES

---

#### Test 3: Four Corners

**Test**: Look at each corner

| Corner | Target X | Target Y | Measured X | Measured Y | Error X | Error Y | Total Error |
|--------|----------|----------|------------|------------|---------|---------|-------------|
| Top-Left | {X} | {Y} | {X} | {Y} | {ΔX} | {ΔY} | {Error} |
| Top-Right | {X} | {Y} | {X} | {Y} | {ΔX} | {ΔY} | {Error} |
| Bottom-Left | {X} | {Y} | {X} | {Y} | {ΔX} | {ΔY} | {Error} |
| Bottom-Right | {X} | {Y} | {X} | {Y} | {ΔX} | {ΔY} | {Error} |

**Average Corner Error**: {XX} px

**Status**: ✅ PASS / ❌ FAIL / ⚠️ MARGINAL

---

#### Test 4: Dynamic Tracking

**Test**: Move gaze from center to corner smoothly

| Aspect | Rating (1-5) | Notes |
|--------|--------------|-------|
| Smoothness | {1-5} | {Notes} |
| Responsiveness | {1-5} | {Notes} |
| Jitter | {1-5} | {Notes} |
| Lag | {1-5} | {Notes} |

**Overall Rating**: {X}/5

---

## Parameter Adjustments

### Iteration 1

**Date**: YYYY-MM-DD HH:MM

**New Parameters**:
```swift
a_ratio: {new value}
b_ratio: {new value}
```

**Rationale**: {Why these values were chosen}

**Results**:
- Center Error: {XX} px (Previous: {XX} px)
- Corner Error: {XX} px (Previous: {XX} px)

**Improvement**: ✅ / ❌

---

### Iteration 2

**Date**: YYYY-MM-DD HH:MM

**New Parameters**:
```swift
a_ratio: {new value}
b_ratio: {new value}
```

**Rationale**: {Why these values were chosen}

**Results**:
- Center Error: {XX} px (Previous: {XX} px)
- Corner Error: {XX} px (Previous: {XX} px)

**Improvement**: ✅ / ❌

---

### Iteration N

*(Repeat as needed)*

---

## Final Parameters

```swift
// For DeviceLUT.swift
"{DEVICE_ID}": DeviceParameters(
    name: "{Device Name}",
    screenSize: CGSize(width: {width}, height: {height}),
    resolution: CGSize(width: {width}, height: {height}),
    a_ratio: {final_a_ratio},
    b_ratio: {final_b_ratio},
    ppi: {ppi},
    safeAreaBottom: {bottom_inset}
),
```

---

## Verification Results

### Final Test Summary

| Test | Target | Actual | Status |
|------|--------|--------|--------|
| Center Accuracy | < 20px | {XX}px | ✅/❌ |
| Edge Clamping | 100% | {XX}% | ✅/❌ |
| Corner Accuracy | < 50px | {XX}px | ✅/❌ |
| Stability | Low jitter | {Rating} | ✅/❌ |

### Overall Assessment

**Status**: ✅ APPROVED / ⚠️ CONDITIONAL / ❌ REJECTED

**Confidence Level**: {High/Medium/Low}

**Notes**:
- {Additional notes}
- {Any remaining issues}
- {Recommendations for future calibrations}

---

## Approval

**Calibration Completed By**: __________________ Date: ________

**Reviewed By**: __________________ Date: ________

**Approved**: ✅ / ❌

**Signature**: __________________

---

## Additional Notes

### Device-Specific Observations

{Any device-specific behavior or characteristics}

### Environmental Factors

{Any environmental factors that may have affected calibration}

### User-Specific Notes

{If calibration was done by a specific user, note any user-specific factors}

### Recommendations

- {Recommendations for this device}
- {Recommendations for similar devices}
- {Recommendations for future calibrations}

---

## Appendix

### Test Photos

*(Attach photos if applicable)*

### Screenshots

*(Attach screenshots showing test results)*

### Data Export

*(Export raw data if needed)*

```json
{
  "deviceId": "{DEVICE_ID}",
  "deviceName": "{Device Name}",
  "calibrationDate": "YYYY-MM-DD",
  "parameters": {
    "a_ratio": {value},
    "b_ratio": {value}
  },
  "testResults": {
    "centerError": {value},
    "cornerError": {value},
    "edgeClamping": true/false
  }
}
```

---

**Document Version**: 1.0
**Calibration Template Last Updated**: 2025-02-19
