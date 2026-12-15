//
//  DeviceLayoutContext.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

/// The full set of device and container values passed into `ConditionalDeviceLayout`.
public struct DeviceLayoutContext: Sendable, Equatable {
    /// The current platform family, with iPad detected at runtime on iOS.
    public let platform: DevicePlatform

    /// The coarse compact-or-regular layout mode.
    public let layout: DeviceLayout

    /// The current container width in points.
    public let width: CGFloat

    /// The current container height in points.
    public let height: CGFloat

    /// The current container size in points.
    public let size: CGSize

    /// The configured width bucket for the current container width.
    public let widthClass: DeviceWidth

    /// The configuration used to derive layout and width values.
    public let layoutConfiguration: DeviceLayoutConfiguration

    /// SwiftUI's horizontal size class, when available.
    public let horizontalSizeClass: UserInterfaceSizeClass?

    /// SwiftUI's vertical size class, when available.
    public let verticalSizeClass: UserInterfaceSizeClass?

    /// The fold state on foldable devices, or `nil` when unavailable. Not intended for layout decisions.
    public let hingeStatus: DeviceHingeStatus?

    /// Creates a context from explicit width and height values.
    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        width: CGFloat,
        height: CGFloat,
        widthClass: DeviceWidth,
        layoutConfiguration: DeviceLayoutConfiguration = .default,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?,
        hingeStatus: DeviceHingeStatus? = nil
    ) {
        self.platform = platform
        self.layout = layout
        self.width = width
        self.height = height
        self.size = CGSize(width: width, height: height)
        self.widthClass = widthClass
        self.layoutConfiguration = layoutConfiguration
        self.horizontalSizeClass = horizontalSizeClass
        self.verticalSizeClass = verticalSizeClass
        self.hingeStatus = hingeStatus
    }

    /// Creates a context from a `CGSize`.
    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        size: CGSize,
        widthClass: DeviceWidth,
        layoutConfiguration: DeviceLayoutConfiguration = .default,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?,
        hingeStatus: DeviceHingeStatus? = nil
    ) {
        self.platform = platform
        self.layout = layout
        self.width = size.width
        self.height = size.height
        self.size = size
        self.widthClass = widthClass
        self.layoutConfiguration = layoutConfiguration
        self.horizontalSizeClass = horizontalSizeClass
        self.verticalSizeClass = verticalSizeClass
        self.hingeStatus = hingeStatus
    }
}

public extension DeviceLayoutContext {
    /// A convenience flag for compact-width iPhone layouts with regular vertical space.
    var isPhoneLandscapeLike: Bool {
        platform == .iOS &&
            horizontalSizeClass == .compact &&
            verticalSizeClass == .regular
    }

    /// Whether the current width is at least the configured wide breakpoint.
    var isWide: Bool {
        width >= layoutConfiguration.wideWidthMinimum
    }

    /// Returns whether the current width is at least the supplied point value.
    func isAtLeast(_ width: CGFloat) -> Bool {
        self.width >= width
    }
}

extension DeviceLayoutContext {
    @MainActor
    static func current(
        size: CGSize,
        layoutConfiguration: DeviceLayoutConfiguration,
        platformOverride: DevicePlatform?,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?,
        hingeStatus: DeviceHingeStatus? = nil
    ) -> DeviceLayoutContext {
        DeviceLayoutContext(
            platform: platformOverride ?? DevicePlatform.current,
            layout: DeviceLayout.current(
                width: size.width,
                horizontalSizeClass: horizontalSizeClass,
                configuration: layoutConfiguration
            ),
            size: size,
            widthClass: DeviceWidth.current(width: size.width, configuration: layoutConfiguration),
            layoutConfiguration: layoutConfiguration,
            horizontalSizeClass: horizontalSizeClass,
            verticalSizeClass: verticalSizeClass,
            hingeStatus: hingeStatus
        )
    }
}
