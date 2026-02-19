# Eye Tracking Optimization Research and Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Research and implement optimizations for ARKit-based eye tracking to improve accuracy, stability, and user experience.

**Architecture:** Research-driven implementation with iterative testing and validation. Focus on smoothing algorithms, calibration techniques, and coordinate transformation improvements.

**Tech Stack:** ARKit, RealityKit, SwiftUI, CoreMotion, Accelerometer/Gyroscope data

---

## Background

Current implementation (`detectGazePoint` in `CustomARViewContainer.swift`) uses a direct coordinate transformation approach:
1. Extract `lookAtPoint` from `ARFaceAnchor` (3D point in face-local space)
2. Transform to world space via `faceAnchor.transform`
3. Transform to screen space via inverse camera transform
4. Map to 2D screen coordinates using device-specific scaling

**Known Issues:**
- Raw gaze data is jittery (no smoothing)
- Hardcoded device-specific magic numbers in `Helper.swift`
- No user calibration for individual eye characteristics
- No compensation for head movement vs eye movement
- Single blend shape threshold for all users

---

## Task 1: Research Latest ARKit Eye Tracking Best Practices

**Files:**
- Reference: `CustomARViewContainer.swift:77-99`
- Reference: `Helper.swift:11-28`

**Step 1: Document current ARFaceTrackingConfiguration capabilities**

Research areas to investigate:
- `ARFaceTrackingConfiguration` maximum frame rate and quality settings
- `isWorldTrackingEnabled` impact on eye tracking accuracy
- `maximumNumberOfTrackedFaces` relevance for front-facing camera
- New iOS 17+ ARKit features for eye tracking
- Vision Pro eye tracking API differences/applicability

**Step 2: Study coordinate transformation best practices**

Key questions:
- Should we use `lookAtPoint` or calculate ray intersection manually?
- Is the current camera inverse transform approach optimal?
- Should we account for device tilt using CoreMotion?
- Are there better projection matrix calculations?

**Step 3: Investigate smoothing and filtering techniques**

Research:
- Moving average with exponential weighting
- Kalman filter implementation for 2D gaze points
- Low-pass filters for high-frequency jitter reduction
- Adaptive smoothing based on movement speed
- Industry-standard parameters (50-100ms smoothing window)

**Step 4: Explore calibration techniques**

Options to research:
- One-point calibration (screen center reference)
- Multi-point calibration (9-point or 16-point grid)
- Per-user offset storage and adjustment
- Dynamic threshold tuning based on user characteristics

**Deliverable:** Create research summary document at `docs/research/eye-tracking-best-practices.md`

---

## Task 2: Implement Smoothing Algorithm

**Files:**
- Modify: `CustomARViewContainer.swift:77-99`
- Create: `Eye-Tracker/Eye-Tracker/GazeSmoothing.swift`

**Step 1: Create exponential moving average smoother**

```swift
// GazeSmoothing.swift
import Foundation
import CoreGraphics

class GazeSmoothing {
    private var smoothedPoint: CGPoint?
    private let alpha: CGFloat // 0.0-1.0, lower = more smoothing

    init(alpha: CGFloat = 0.3) {
        self.alpha = alpha
    }

    func smooth(_ point: CGPoint) -> CGPoint {
        if let smoothed = smoothedPoint {
            let newX = smoothed.x + alpha * (point.x - smoothed.x)
            let newY = smoothed.y + alpha * (point.y - smoothed.y)
            smoothedPoint = CGPoint(x: newX, y: newY)
        } else {
            smoothedPoint = point
        }
        return smoothedPoint ?? point
    }

    func reset() {
        smoothedPoint = nil
    }
}
```

**Step 2: Integrate smoother into CustomARView**

```swift
// In CustomARView class
private let gazeSmoother = GazeSmoothing(alpha: 0.3)

private func detectGazePoint(faceAnchor: ARFaceAnchor) {
    // ... existing transformation code ...

    let focusPoint = CGPoint(
        x: CGFloat(screenX).clamped(to: Ranges.widthRange),
        y: CGFloat(screenY).clamped(to: Ranges.heightRange)
    )

    let smoothedPoint = gazeSmoother.smooth(focusPoint)

    DispatchQueue.main.async {
        self.lookAtPoint = smoothedPoint
    }
}
```

**Step 3: Add reset on tracking state change**

```swift
func pauseSession() {
    smoothedPoint = nil
    session.pause()
}
```

**Step 4: Test smoothing behavior**

Run on device and observe:
- Reduced jitter when gaze is steady
- Responsiveness maintained during rapid eye movements
- No lag introduced

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/GazeSmoothing.swift
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git commit -m "feat: add exponential moving average smoothing for gaze points"
```

---

## Task 3: Implement Kalman Filter for Advanced Smoothing

**Files:**
- Create: `Eye-Tracker/Eye-Tracker/KalmanFilter.swift`
- Modify: `Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift`

**Step 1: Create 2D Kalman filter implementation**

```swift
// KalmanFilter.swift
import Foundation
import CoreGraphics
import simd

class KalmanFilter {
    private var x: simd_float2 // State estimate
    private var P: simd_float2x2 // Error covariance
    private var Q: simd_float2x2 // Process noise
    private var R: simd_float2x2 // Measurement noise
    private var H: simd_float2x2 // Measurement matrix
    private var I: simd_float2x2 // Identity matrix

    init(processNoise: Float = 0.01, measurementNoise: Float = 0.1) {
        x = simd_float2(0, 0)
        P = matrix_identity_float2x2
        Q = matrix_identity_float2x2 * processNoise
        R = matrix_identity_float2x2 * measurementNoise
        H = matrix_identity_float2x2
        I = matrix_identity_float2x2
    }

    func predict(velocity: simd_float2 = .zero) -> simd_float2 {
        // Simple constant velocity model
        x = x + velocity * 0.016 // Assume ~60fps
        P = P + Q
        return x
    }

    func update(measurement: simd_float2) -> simd_float2 {
        let y = measurement - H * x // Innovation
        let S = H * P * transpose(H) + R // Innovation covariance
        let K = P * transpose(H) * inverse(S) // Kalman gain

        x = x + K * y
        P = (I - K * H) * P

        return x
    }

    func smooth(point: CGPoint, velocity: simd_float2 = .zero) -> CGPoint {
        _ = predict(velocity: velocity)
        let measured = simd_float2(Float(point.x), Float(point.y))
        let estimated = update(measurement: measured)
        return CGPoint(x: CGFloat(estimated.x), y: CGFloat(estimated.y))
    }

    func reset() {
        x = simd_float2(0, 0)
        P = matrix_identity_float2x2
    }
}
```

**Step 2: Add Kalman filter option to CustomARView**

```swift
private var kalmanFilter: KalmanFilter?
private var useKalmanFilter: Bool = true
private var lastPoint: CGPoint?
private var lastTimestamp: Date?

private func detectGazePoint(faceAnchor: ARFaceAnchor) {
    // ... existing transformation code ...

    let focusPoint = CGPoint(
        x: CGFloat(screenX).clamped(to: Ranges.widthRange),
        y: CGFloat(screenY).clamped(to: Ranges.heightRange)
    )

    let smoothedPoint: CGPoint
    if useKalmanFilter {
        if kalmanFilter == nil {
            kalmanFilter = KalmanFilter()
        }

        let velocity = calculateVelocity(to: focusPoint)
        smoothedPoint = kalmanFilter?.smooth(point: focusPoint, velocity: velocity) ?? focusPoint
        lastPoint = focusPoint
        lastTimestamp = Date()
    } else {
        smoothedPoint = gazeSmoother.smooth(focusPoint)
    }

    DispatchQueue.main.async {
        self.lookAtPoint = smoothedPoint
    }
}

private func calculateVelocity(to point: CGPoint) -> simd_float2 {
    guard let last = lastPoint,
          let lastTime = lastTimestamp else {
        return .zero
    }

    let dt = Float(Date().timeIntervalSince(lastTime))
    guard dt > 0 else { return .zero }

    return simd_float2(
        Float(point.x - last.x) / dt,
        Float(point.y - last.y) / dt
    )
}
```

**Step 3: Add UI toggle for smoothing method**

**Step 4: Test and compare smoothing methods**

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/KalmanFilter.swift
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git add Eye-Tracker/Eye-Tracker/ContentView.swift
git commit -m "feat: add Kalman filter option for advanced gaze smoothing"
```

---

## Task 4: Implement Device-Agnostic Coordinate Mapping

**Files:**
- Modify: `Eye-Tracker/Eye-Tracker/Helper.swift`
- Modify: `Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift`

**Step 1: Remove hardcoded device ratios**

Current problematic code:
```swift
let a_ratio=(1125/458)/0.0623908297  // iPhone XS Max specific
let b_ratio=(2436/458)/0.135096943231532
```

**Step 2: Implement dynamic FOV-based calculation**

```swift
// Helper.swift
import ARKit

struct Device {
    private static let defaultFOV: Float = .pi / 3  // 60 degrees approximate

    static var screenSize: CGSize {
        let screenBounds = UIScreen.main.bounds
        let scale = UIScreen.main.scale

        return CGSize(
            width: screenBounds.width * scale,
            height: screenBounds.height * scale
        )
    }

    static var frameSize: CGSize {
        let bounds = UIScreen.main.bounds
        // Account for safe area
        let window = UIApplication.shared.windows.first
        let topPadding = window?.safeAreaInsets.top ?? 0
        let bottomPadding = window?.safeAreaInsets.bottom ?? 0

        return CGSize(
            width: bounds.width,
            height: bounds.height - topPadding - bottomPadding
        )
    }

    static func fieldOfView(for configuration: ARFaceTrackingConfiguration) -> Float {
        // ARKit doesn't expose FOV directly for face tracking
        // Use empirical value based on device
        let screenSize = UIScreen.main.nativeBounds
        let isPhone = screenSize.width < screenSize.height

        if isPhone {
            return defaultFOV
        } else {
            return defaultFOV * 1.2  // iPad typically wider FOV
        }
    }
}
```

**Step 3: Update coordinate transformation in CustomARView**

```swift
private func detectGazePoint(faceAnchor: ARFaceAnchor) {
    let lookAtPoint = faceAnchor.lookAtPoint
    guard let cameraTransform = session.currentFrame?.camera.transform else {
        return
    }

    let lookAtPointInWorld = faceAnchor.transform * simd_float4(lookAtPoint, 1)
    let transformedLookAtPoint = simd_mul(simd_inverse(cameraTransform), lookAtPointInWorld)

    // Use FOV-based projection instead of hardcoded ratios
    let fov = Device.fieldOfView(for: configuration)
    let aspectRatio = Float(Device.frameSize.width / Device.frameSize.height)

    // Project 3D point to 2D screen
    let z = transformedLookAtPoint.z
    guard z > 0 else { return }  // Point is behind camera

    let screenX = (transformedLookAtPoint.x / z) / tan(fov / 2) * 0.5 + 0.5
    let screenY = (transformedLookAtPoint.y / z) / (tan(fov / 2) / aspectRatio) * 0.5 + 0.5

    let focusPoint = CGPoint(
        x: CGFloat(screenX) * Device.frameSize.width,
        y: CGFloat(screenY) * Device.frameSize.height
    ).clamped(toFrame: Device.frameSize)

    // ... rest of smoothing code
}
```

**Step 4: Add calibration offset support**

```swift
// In CustomARView
private var calibrationOffset: CGPoint = .zero

func setCalibrationOffset(_ offset: CGPoint) {
    calibrationOffset = offset
}

// Apply offset in detectGazePoint
let focusPoint = CGPoint(
    x: CGFloat(screenX) * Device.frameSize.width + calibrationOffset.x,
    y: CGFloat(screenY) * Device.frameSize.height + calibrationOffset.y
)
```

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/Helper.swift
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git commit -m "refactor: replace hardcoded device ratios with FOV-based projection"
```

---

## Task 5: Add User Calibration Interface

**Files:**
- Create: `Eye-Tracker/Eye-Tracker/CalibrationView.swift`
- Modify: `Eye-Tracker/Eye-Tracker/ContentView.swift`

**Step 1: Create calibration overlay view**

```swift
// CalibrationView.swift
import SwiftUI

struct CalibrationView: View {
    @Binding var isPresented: Bool
    @Binding var calibrationOffset: CGPoint
    let gazePoint: CGPoint?

    enum CalibrationStep {
        case center, topLeft, topRight, bottomLeft, bottomRight, complete
    }

    @State private var currentStep: CalibrationStep = .center
    @State private var offsets: [CalibrationStep: CGPoint] = [:]
    @State private var holdTimer: Timer?
    @State private var holdProgress: Double = 0

    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.7)
                .ignoresSafeArea()

            VStack {
                Text("Calibrate Eye Tracking")
                    .font(.title)
                    .foregroundColor(.white)
                    .padding()

                Text(instructions)
                    .font(.body)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding()

                Spacer()

                // Calibration target
                targetView
                    .frame(width: 60, height: 60)

                Spacer()

                // Progress indicator
                if holdTimer != nil {
                    ProgressView(value: holdProgress, total: 2.0)
                        .progressViewStyle(.linear)
                        .frame(width: 200)
                        .tint(.blue)
                }

                Button("Skip Calibration") {
                    isPresented = false
                }
                .buttonStyle(.bordered)
                .padding()
            }
        }
        .onChange(of: gazePoint) { _, newPoint in
            checkGazeAtTarget(newPoint)
        }
    }

    var instructions: String {
        switch currentStep {
        case .center:
            return "Look at the center target and hold for 2 seconds"
        case .topLeft:
            return "Look at the top-left target"
        case .topRight:
            return "Look at the top-right target"
        case .bottomLeft:
            return "Look at the bottom-left target"
        case .bottomRight:
            return "Look at the bottom-right target"
        case .complete:
            return "Calibration complete!"
        }
    }

    @ViewBuilder
    var targetView: some View {
        let position = targetPosition

        Circle()
            .fill(holdTimer != nil ? Color.green : Color.blue)
            .frame(width: 40, height: 40)
            .position(position)
    }

    var targetPosition: CGPoint {
        let frame = UIScreen.main.bounds
        let padding: CGFloat = 80

        switch currentStep {
        case .center:
            return CGPoint(x: frame.midX, y: frame.midY)
        case .topLeft:
            return CGPoint(x: padding, y: padding + 50)
        case .topRight:
            return CGPoint(x: frame.width - padding, y: padding + 50)
        case .bottomLeft:
            return CGPoint(x: padding, y: frame.height - padding)
        case .bottomRight:
            return CGPoint(x: frame.width - padding, y: frame.height - padding)
        case .complete:
            return CGPoint(x: frame.midX, y: frame.midY)
        }
    }

    private func checkGazeAtTarget(_ point: CGPoint?) {
        guard let point = point else { return }

        let target = targetPosition
        let distance = sqrt(pow(point.x - target.x, 2) + pow(point.y - target.y, 2))

        if distance < 50 {  // Within target radius
            if holdTimer == nil {
                startHoldTimer()
            }
        } else {
            cancelHoldTimer()
        }
    }

    private func startHoldTimer() {
        holdProgress = 0
        holdTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            holdProgress += 0.1
            if holdProgress >= 2.0 {
                completeStep()
            }
        }
    }

    private func cancelHoldTimer() {
        holdTimer?.invalidate()
        holdTimer = nil
        holdProgress = 0
    }

    private func completeStep() {
        cancelHoldTimer()

        if let currentGaze = gazePoint {
            offsets[currentStep] = currentGaze
        }

        switch currentStep {
        case .center:
            currentStep = .topLeft
        case .topLeft:
            currentStep = .topRight
        case .topRight:
            currentStep = .bottomLeft
        case .bottomLeft:
            currentStep = .bottomRight
        case .bottomRight:
            calculateCalibration()
            currentStep = .complete
        case .complete:
            isPresented = false
        }
    }

    private func calculateCalibration() {
        // Calculate average offset from expected positions
        var totalX: CGFloat = 0
        var totalY: CGFloat = 0
        var count = 0

        let expectedPositions: [CalibrationStep: CGPoint] = [
            .center: CGPoint(x: UIScreen.main.bounds.midX, y: UIScreen.main.bounds.midY),
            .topLeft: CGPoint(x: 80, y: 130),
            .topRight: CGPoint(x: UIScreen.main.bounds.width - 80, y: 130),
            .bottomLeft: CGPoint(x: 80, y: UIScreen.main.bounds.height - 80),
            .bottomRight: CGPoint(x: UIScreen.main.bounds.width - 80, y: UIScreen.main.bounds.height - 80)
        ]

        for (step, expected) in expectedPositions {
            if let observed = offsets[step] {
                totalX += expected.x - observed.x
                totalY += expected.y - observed.y
                count += 1
            }
        }

        if count > 0 {
            calibrationOffset = CGPoint(x: totalX / CGFloat(count), y: totalY / CGFloat(count))
        }
    }
}
```

**Step 2: Add calibration button to ContentView**

```swift
@State private var showCalibration = false
@State private var calibrationOffset: CGPoint = .zero

var body: some View {
    ZStack(alignment: .bottom) {
        CustomARViewContainer(
            eyeGazeActive: $eyeGazeActive,
            lookAtPoint: $lookAtPoint,
            isEyebrowRaised: $isEyebrowRaised,
            calibrationOffset: $calibrationOffset
        )

        VStack {
            Button("Calibrate") {
                showCalibration = true
            }
            .padding()

            Button(action: {
                eyeGazeActive.toggle()
            }, label: {
                Text(eyeGazeActive ? "Stop" : "Start")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            })
            .padding(.bottom, 50)
        }

        if showCalibration {
            CalibrationView(
                isPresented: $showCalibration,
                calibrationOffset: $calibrationOffset,
                gazePoint: lookAtPoint
            )
        }
    }
}
```

**Step 3: Update CustomARViewContainer to accept calibration offset**

```swift
@Binding var calibrationOffset: CGPoint

// Pass to CustomARView
return CustomARView(
    eyeGazeActive: $eyeGazeActive,
    lookAtPoint: $lookAtPoint,
    isEyebrowRaised: $isEyebrowRaised,
    calibrationOffset: $calibrationOffset
)
```

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/CalibrationView.swift
git add Eye-Tracker/Eye-Tracker/ContentView.swift
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git commit -m "feat: add 5-point calibration interface for per-user accuracy"
```

---

## Task 6: Add Advanced Configuration Options

**Files:**
- Create: `Eye-Tracker/Eye-Tracker/TrackingSettings.swift`
- Modify: `Eye-Tracker/Eye-Tracker/ContentView.swift`

**Step 1: Create settings model**

```swift
// TrackingSettings.swift
import Foundation

enum SmoothingType: String, CaseIterable, Identifiable {
    case none = "None"
    case exponential = "Exponential"
    case kalman = "Kalman"

    var id: String { rawValue }
}

struct TrackingSettings {
    var smoothingType: SmoothingType = .kalman
    var smoothingAlpha: Double = 0.3  // For exponential
    var kalmanProcessNoise: Double = 0.01
    var kalmanMeasurementNoise: Double = 0.1
    var showDebugInfo: Bool = false
    var showGazeTrail: Bool = false
    var trailLength: Int = 10
    var confidenceThreshold: Float = 0.5

    static let `default` = TrackingSettings()
}
```

**Step 2: Create settings view**

```swift
// SettingsView.swift
import SwiftUI

struct SettingsView: View {
    @Binding var isPresented: Bool
    @Binding var settings: TrackingSettings

    var body: some View {
        NavigationView {
            Form {
                Section("Smoothing") {
                    Picker("Type", selection: $settings.smoothingType) {
                        ForEach(SmoothingType.allCases) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }

                    if settings.smoothingType == .exponential {
                        VStack(alignment: .leading) {
                            Text("Alpha: \(settings.smoothingAlpha, format: .number.precision(.fractionLength(2)))")
                            Slider(value: $settings.smoothingAlpha, in: 0.01...1.0)
                            Text("Lower = smoother, Higher = more responsive")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    if settings.smoothingType == .kalman {
                        VStack(alignment: .leading) {
                            Text("Process Noise: \(settings.kalmanProcessNoise, format: .number.precision(.fractionLength(3)))")
                            Slider(value: $settings.kalmanProcessNoise, in: 0.001...0.1)
                        }

                        VStack(alignment: .leading) {
                            Text("Measurement Noise: \(settings.kalmanMeasurementNoise, format: .number.precision(.fractionLength(3)))")
                            Slider(value: $settings.kalmanMeasurementNoise, in: 0.01...1.0)
                        }
                    }
                }

                Section("Debug") {
                    Toggle("Show Debug Info", isOn: $settings.showDebugInfo)
                    Toggle("Show Gaze Trail", isOn: $settings.showGazeTrail)

                    if settings.showGazeTrail {
                        Stepper("Trail Length: \(settings.trailLength)", value: $settings.trailLength, in: 5...50)
                    }
                }

                Section("Advanced") {
                    VStack(alignment: .leading) {
                        Text("Confidence Threshold: \(settings.confidenceThreshold, format: .number.precision(.fractionLength(2)))")
                        Slider(value: $settings.confidenceThreshold, in: 0.0...1.0)
                    }
                }
            }
            .navigationTitle("Tracking Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        isPresented = false
                    }
                }
            }
        }
    }
}
```

**Step 3: Persist settings with UserDefaults**

```swift
extension TrackingSettings {
    private static let key = "com.eyetracker.settings"

    static func load() -> TrackingSettings {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode(TrackingSettings.self, from: data) else {
            return .default
        }
        return decoded
    }

    func save() {
        if let encoded = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(encoded, forKey: Self.key)
        }
    }
}
```

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/TrackingSettings.swift
git add Eye-Tracker/Eye-Tracker/SettingsView.swift
git add Eye-Tracker/Eye-Tracker/ContentView.swift
git commit -m "feat: add configurable tracking settings with persistence"
```

---

## Task 7: Add Confidence-Based Filtering

**Files:**
- Modify: `Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift`

**Step 1: Extract tracking quality from ARFaceAnchor**

```swift
private func detectGazePoint(faceAnchor: ARFaceAnchor) {
    // Check tracking quality
    let trackingQuality = faceAnchor.trackingQuality
    if trackingQuality == .notTracked {
        DispatchQueue.main.async {
            self.lookAtPoint = nil
        }
        return
    }

    // Check face anchor confidence
    if let faceGeometry = faceAnchor.geometry,
       faceGeometry.vertices.count < 1220 {  // Expected vertex count
        // Low quality tracking
        return
    }

    let lookAtPoint = faceAnchor.lookAtPoint
    // ... rest of transformation
}
```

**Step 2: Add timestamp for stale data detection**

```swift
private var lastValidTimestamp: Date?
private let staleDataThreshold: TimeInterval = 0.1

private func detectGazePoint(faceAnchor: ARFaceAnchor) {
    let now = Date()
    let anchorTimestamp = faceAnchor.timestamp

    // Check for stale data
    if let last = lastValidTimestamp,
       now.timeIntervalSince(last) > staleDataThreshold {
        DispatchQueue.main.async {
            self.lookAtPoint = nil
        }
    }

    lastValidTimestamp = now
    // ... rest of transformation
}
```

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git commit -m "feat: add confidence-based filtering for low-quality tracking"
```

---

## Task 8: Performance Optimization

**Files:**
- Modify: `Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift`

**Step 1: Optimize coordinate transformation calculations**

```swift
// Cache frequently accessed values
private var cachedFrameSize: CGSize?
private var cachedFOV: Float?

private func updateCachedValues() {
    let currentFrameSize = Device.frameSize
    if cachedFrameSize != currentFrameSize {
        cachedFrameSize = currentFrameSize
        cachedFOV = Device.fieldOfView(for: configuration)
    }
}
```

**Step 2: Reduce main thread updates**

```swift
// Only update when point moved significantly
private var lastReportedPoint: CGPoint?
private let minimumMovementThreshold: CGFloat = 2.0

private func reportGazePoint(_ point: CGPoint) {
    if let last = lastReportedPoint {
        let dx = abs(point.x - last.x)
        let dy = abs(point.y - last.y)
        if dx < minimumMovementThreshold && dy < minimumMovementThreshold {
            return  // Skip update
        }
    }

    lastReportedPoint = point
    DispatchQueue.main.async {
        self.lookAtPoint = point
    }
}
```

**Commit:**
```bash
git add Eye-Tracker/Eye-Tracker/CustomARViewContainer.swift
git commit -m "perf: optimize coordinate transformations and reduce update frequency"
```

---

## Task 9: Add Documentation and Testing Guide

**Files:**
- Create: `docs/EYE_TRACKING_GUIDE.md`
- Create: `docs/CALIBRATION_GUIDE.md`

**Step 1: Create comprehensive eye tracking guide**

Document:
- Algorithm explanation
- Smoothing techniques comparison
- Best practices
- Known limitations
- Troubleshooting

**Step 2: Create calibration guide**

Document:
- Why calibration matters
- How to perform calibration
- Interpreting results
- Re-calibration recommendations

**Commit:**
```bash
git add docs/EYE_TRACKING_GUIDE.md
git add docs/CALIBRATION_GUIDE.md
git commit -m "docs: add eye tracking and calibration guides"
```

---

## Implementation Order

Execute tasks sequentially:
1. Task 1 - Research (foundational)
2. Task 2 - Basic smoothing (quick win)
3. Task 4 - Device-agnostic mapping (compatibility)
4. Task 3 - Kalman filter (advanced smoothing)
5. Task 5 - Calibration (UX improvement)
6. Task 6 - Settings (customization)
7. Task 7 - Confidence filtering (reliability)
8. Task 8 - Performance optimization (polish)
9. Task 9 - Documentation (maintenance)

---

## Success Criteria

After implementation, the app should demonstrate:
- [ ] Reduced gaze jitter (visible in circle movement)
- [ ] Works across different iPhone models without hardcoded values
- [ ] User can calibrate for their specific eye characteristics
- [ ] Settings persist between app launches
- [ ] Smooth 60fps performance
- [ ] Clear visual feedback during calibration
- [ ] Comprehensive documentation for future developers

---

## References for Further Research

1. Apple Developer Documentation:
   - ARFaceTrackingConfiguration
   - ARFaceAnchor
   - ARFaceGeometry

2. Academic Papers on Eye Tracking:
   - Smoothing algorithms for gaze estimation
   - Calibration techniques for consumer eye trackers
   - Error metrics and evaluation methods

3. Open Source Implementations:
   - Eye tracking iOS prototypes
   - Kalman filter implementations in Swift
   - ARKit sample code
