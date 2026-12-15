//
//  DeviceSizeKitTests.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import Testing
import SwiftUI
@testable import DeviceSizeKit

@Test func widthClassUsesCompactRegularAndWideBreakpoints() {
    #expect(DeviceWidth.current(width: 599) == .compact)
    #expect(DeviceWidth.current(width: 600) == .regular)
    #expect(DeviceWidth.current(width: 899) == .regular)
    #expect(DeviceWidth.current(width: 900) == .wide)
}

@Test func layoutPrefersHorizontalSizeClassWhenAvailable() {
    #expect(DeviceLayout.current(width: 900, horizontalSizeClass: .compact) == .compact)
    #expect(DeviceLayout.current(width: 320, horizontalSizeClass: .regular) == .regular)
}

@Test func layoutFallsBackToWidthWhenSizeClassIsUnavailable() {
    #expect(DeviceLayout.current(width: 699, horizontalSizeClass: nil) == .compact)
    #expect(DeviceLayout.current(width: 700, horizontalSizeClass: nil) == .regular)
}

@Test func contextStoresWidthHeightAndSizeConsistently() {
    let context = DeviceLayoutContext(
        platform: .iPadOS,
        layout: .regular,
        width: 1_024,
        height: 768,
        widthClass: .wide,
        horizontalSizeClass: .regular,
        verticalSizeClass: .regular
    )

    #expect(context.width == 1_024)
    #expect(context.height == 768)
    #expect(context.size == CGSize(width: 1_024, height: 768))
}

@Test func contextConvenienceHelpersUseWidthAndSizeClasses() {
    let context = DeviceLayoutContext(
        platform: .iOS,
        layout: .compact,
        width: 932,
        height: 430,
        widthClass: .wide,
        horizontalSizeClass: .compact,
        verticalSizeClass: .regular
    )

    #expect(context.isPhoneLandscapeLike)
    #expect(context.isWide)
    #expect(context.isAtLeast(900))
    #expect(!context.isAtLeast(1_000))
}

@Test func configurationControlsWidthAndLayoutBreakpoints() {
    let configuration = DeviceLayoutConfiguration(
        compactWidthUpperBound: 500,
        regularLayoutMinimumWidth: 650,
        wideWidthMinimum: 800
    )

    #expect(DeviceWidth.current(width: 499, configuration: configuration) == .compact)
    #expect(DeviceWidth.current(width: 500, configuration: configuration) == .regular)
    #expect(DeviceWidth.current(width: 800, configuration: configuration) == .wide)
    #expect(DeviceLayout.current(width: 649, horizontalSizeClass: nil, configuration: configuration) == .compact)
    #expect(DeviceLayout.current(width: 650, horizontalSizeClass: nil, configuration: configuration) == .regular)
}

@Test func contextUsesConfiguredWideThreshold() {
    let configuration = DeviceLayoutConfiguration(wideWidthMinimum: 800)
    let context = DeviceLayoutContext(
        platform: .iPadOS,
        layout: .regular,
        width: 850,
        height: 1_024,
        widthClass: .wide,
        layoutConfiguration: configuration,
        horizontalSizeClass: .regular,
        verticalSizeClass: .regular
    )

    #expect(context.isWide)
}

@MainActor
@Test func currentContextUsesConfigurationAndPlatformOverride() {
    let configuration = DeviceLayoutConfiguration(
        compactWidthUpperBound: 500,
        regularLayoutMinimumWidth: 650,
        wideWidthMinimum: 800
    )

    let context = DeviceLayoutContext.current(
        size: CGSize(width: 800, height: 600),
        layoutConfiguration: configuration,
        platformOverride: .visionOS,
        horizontalSizeClass: nil,
        verticalSizeClass: nil
    )

    #expect(context.platform == .visionOS)
    #expect(context.layout == .regular)
    #expect(context.widthClass == .wide)
    #expect(context.layoutConfiguration == configuration)
}

@Test func contextHingeStatusDefaultsToNilAndIsStored() {
    let plain = DeviceLayoutContext(
        platform: .iOS,
        layout: .compact,
        width: 400,
        height: 800,
        widthClass: .compact,
        horizontalSizeClass: .compact,
        verticalSizeClass: .regular
    )
    let folded = DeviceLayoutContext(
        platform: .iOS,
        layout: .regular,
        width: 700,
        height: 800,
        widthClass: .regular,
        horizontalSizeClass: .regular,
        verticalSizeClass: .regular,
        hingeStatus: .partiallyOpen
    )

    #expect(plain.hingeStatus == nil)
    #expect(folded.hingeStatus == .partiallyOpen)
}
