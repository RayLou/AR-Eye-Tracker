//
//  DeviceLUT.swift
//  Eye-Tracker
//
//  Created by Claude Sonnet 4.5 on 2025-02-19.
//  Device Lookup Table for multi-device eye tracking support
//

import Foundation
import UIKit

/// Device-specific calibration parameters
struct DeviceParameters {
    let name: String                // Human-readable device name
    let screenSize: CGSize          // Screen size in points
    let resolution: CGSize          // Screen resolution in pixels
    let a_ratio: Double             // Projection ratio A (horizontal)
    let b_ratio: Double             // Projection ratio B (vertical)
    let ppi: Int                    // Pixels per inch
    let safeAreaBottom: CGFloat     // Safe area bottom inset
}

/// Device Lookup Table for all iPhone and iPad models with TrueDepth camera
struct DeviceLUT {

    /// Complete device table for iPhone models (TrueDepth camera required)
    static let devices: [String: DeviceParameters] = [
        // ===== iPhone X Series (2017) =====
        "iPhone10,3": DeviceParameters(
            name: "iPhone X",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone10,6": DeviceParameters(
            name: "iPhone X",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone XS Series (2018) =====
        "iPhone11,2": DeviceParameters(
            name: "iPhone XS",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone11,4": DeviceParameters(
            name: "iPhone XS Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone11,6": DeviceParameters(
            name: "iPhone XS Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone11,8": DeviceParameters(
            name: "iPhone XR",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 828, height: 1792),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 326,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 11 Series (2019) =====
        "iPhone12,1": DeviceParameters(
            name: "iPhone 11",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 828, height: 1792),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 326,
            safeAreaBottom: 34.0
        ),
        "iPhone12,3": DeviceParameters(
            name: "iPhone 11 Pro",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1125, height: 2436),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),
        "iPhone12,5": DeviceParameters(
            name: "iPhone 11 Pro Max",
            screenSize: CGSize(width: 414, height: 896),
            resolution: CGSize(width: 1242, height: 2688),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 458,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 12 Series (2020) =====
        "iPhone13,2": DeviceParameters(
            name: "iPhone 12",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone13,3": DeviceParameters(
            name: "iPhone 12 Pro",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone13,4": DeviceParameters(
            name: "iPhone 12 Pro Max",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone14,5": DeviceParameters(
            name: "iPhone 12 mini",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1080, height: 2340),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 13 Series (2021) =====
        "iPhone14,4": DeviceParameters(
            name: "iPhone 13 mini",
            screenSize: CGSize(width: 375, height: 812),
            resolution: CGSize(width: 1080, height: 2340),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone14,7": DeviceParameters(
            name: "iPhone 13",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone14,2": DeviceParameters(
            name: "iPhone 13 Pro",
            screenSize: CGSize(width: 390, height: 844),
            resolution: CGSize(width: 1170, height: 2532),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone14,3": DeviceParameters(
            name: "iPhone 13 Pro Max",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 14 Series (2022) =====
        "iPhone14,8": DeviceParameters(
            name: "iPhone 14 Plus",
            screenSize: CGSize(width: 428, height: 926),
            resolution: CGSize(width: 1284, height: 2778),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone15,2": DeviceParameters(
            name: "iPhone 14 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone15,3": DeviceParameters(
            name: "iPhone 14 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 15 Series (2023) =====
        "iPhone15,4": DeviceParameters(
            name: "iPhone 15",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone15,5": DeviceParameters(
            name: "iPhone 15 Plus",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone16,1": DeviceParameters(
            name: "iPhone 15 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone16,2": DeviceParameters(
            name: "iPhone 15 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 16 Series (2024) =====
        "iPhone17,3": DeviceParameters(
            name: "iPhone 16",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone17,4": DeviceParameters(
            name: "iPhone 16 Plus",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone17,1": DeviceParameters(
            name: "iPhone 16 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone17,2": DeviceParameters(
            name: "iPhone 16 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone17,5": DeviceParameters(
            name: "iPhone 16e",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPhone 17 Series (2025) =====
        "iPhone18,3": DeviceParameters(
            name: "iPhone 17",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone18,4": DeviceParameters(
            name: "iPhone 17 Air",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone18,1": DeviceParameters(
            name: "iPhone 17 Pro",
            screenSize: CGSize(width: 393, height: 852),
            resolution: CGSize(width: 1179, height: 2556),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),
        "iPhone18,2": DeviceParameters(
            name: "iPhone 17 Pro Max",
            screenSize: CGSize(width: 430, height: 932),
            resolution: CGSize(width: 1290, height: 2796),
            a_ratio: 39.62,
            b_ratio: 39.30,
            ppi: 460,
            safeAreaBottom: 34.0
        ),

        // ===== iPad Pro Models (TrueDepth camera) =====
        "iPad8,11": DeviceParameters(
            name: "iPad Pro 12.9\" (2020)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad13,18": DeviceParameters(
            name: "iPad Pro 12.9\" (2021)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad14,5": DeviceParameters(
            name: "iPad Pro 12.9\" (2022)",
            screenSize: CGSize(width: 1024, height: 1366),
            resolution: CGSize(width: 2048, height: 2732),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad8,9": DeviceParameters(
            name: "iPad Pro 11\" (2020)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad13,4": DeviceParameters(
            name: "iPad Pro 11\" (2021)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad14,3": DeviceParameters(
            name: "iPad Pro 11\" (2022)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad16,6": DeviceParameters(
            name: "iPad Pro 13\" (2024 M4)",
            screenSize: CGSize(width: 1032, height: 1376),
            resolution: CGSize(width: 2064, height: 2752),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),
        "iPad16,1": DeviceParameters(
            name: "iPad Pro 11\" (2024 M4)",
            screenSize: CGSize(width: 834, height: 1194),
            resolution: CGSize(width: 1668, height: 2388),
            a_ratio: 35.0,
            b_ratio: 35.0,
            ppi: 264,
            safeAreaBottom: 0.0
        ),

        // ===== Default fallback for unknown devices =====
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
