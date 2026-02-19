//
//  Helper.swift
//  Eye-Tracker
//
//  Created by Shriram Ghadge on 27/06/23.
//

import SwiftUI
import UIKit

struct Device {
    /// Get current device parameters from lookup table
    static var currentParameters: DeviceParameters {
        var systemInfo = utsname()
        uname(&systemInfo)

        let machineCode = withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(validatingUTF8: $0) ?? ""
            }
        }

        let params = DeviceLUT.devices[machineCode] ?? DeviceLUT.devices["default"]!

        #if DEBUG
        print("=== Device Detection ===")
        print("Machine ID: \(machineCode)")
        print("Device Name: \(params.name)")
        print("Screen Points: \(params.screenSize)")
        print("Resolution: \(params.resolution)")
        print("a_ratio: \(params.a_ratio)")
        print("b_ratio: \(params.b_ratio)")
        print("PPI: \(params.ppi)")
        print("Safe Area Bottom: \(params.safeAreaBottom)")
        print("========================")
        #endif

        return params
    }

    /// Calculate screen size for coordinate mapping (preserves original logic)
    static var screenSize: CGSize {
        let screenWidthPixel: CGFloat = UIScreen.main.nativeBounds.width
        let screenHeightPixel: CGFloat = UIScreen.main.nativeBounds.height
        let ppi: CGFloat = UIScreen.main.scale * 163

        let params = currentParameters

        // Use device-specific ratios from LUT, but preserve original calculation
        let calculatedWidth = (screenWidthPixel / ppi) / params.a_ratio
        let calculatedHeight = (screenHeightPixel / ppi) / params.b_ratio

        return CGSize(width: calculatedWidth, height: calculatedHeight)
    }

    /// Get frame size for coordinate clamping
    static var frameSize: CGSize {
        let bounds = UIScreen.main.bounds

        // Use original hardcoded value for stability
        // TODO: Phase 1 calibration - determine device-specific bottom inset
        let bottomInset: CGFloat = 82.0

        return CGSize(
            width: bounds.width,
            height: bounds.height - bottomInset
        )
    }
}

struct Ranges {
    static let widthRange: ClosedRange<CGFloat> = (0...Device.frameSize.width)
    static let heightRange: ClosedRange<CGFloat> = (0...Device.frameSize.height)
}

extension CGFloat {
    func clamped(to: ClosedRange<CGFloat>) -> CGFloat {
        return to.lowerBound > self ? to.lowerBound
            : to.upperBound < self ? to.upperBound
            : self
    }
}

/// Reference - https://github.com/virakri/eye-tracking-ios-prototype

