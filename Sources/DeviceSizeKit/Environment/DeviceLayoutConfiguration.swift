//
//  DeviceLayoutConfiguration.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import CoreGraphics

/// Breakpoints used to derive `DeviceLayout` and `DeviceWidth`.
public struct DeviceLayoutConfiguration: Sendable, Equatable {
    /// The default breakpoint set used by `deviceSizeContainer()`.
    public static let `default` = Self()

    /// Widths below this value are classified as `DeviceWidth.compact`.
    public var compactWidthUpperBound: CGFloat

    /// Widths at or above this value use `DeviceLayout.regular` when no size class is available.
    public var regularLayoutMinimumWidth: CGFloat

    /// Widths at or above this value are classified as `DeviceWidth.wide`.
    public var wideWidthMinimum: CGFloat

    /// Creates a breakpoint configuration for derived device layout context.
    public init(
        compactWidthUpperBound: CGFloat = 600,
        regularLayoutMinimumWidth: CGFloat = 700,
        wideWidthMinimum: CGFloat = 900
    ) {
        self.compactWidthUpperBound = compactWidthUpperBound
        self.regularLayoutMinimumWidth = regularLayoutMinimumWidth
        self.wideWidthMinimum = wideWidthMinimum
    }
}
