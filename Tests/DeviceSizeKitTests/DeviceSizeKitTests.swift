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
