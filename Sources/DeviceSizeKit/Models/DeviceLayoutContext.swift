//
//  DeviceLayoutContext.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public struct DeviceLayoutContext: Sendable, Equatable {
    public let platform: DevicePlatform
    public let layout: DeviceLayout
    public let width: CGFloat
    public let height: CGFloat
    public let size: CGSize
    public let widthClass: DeviceWidth
    public let layoutConfiguration: DeviceLayoutConfiguration
    public let horizontalSizeClass: UserInterfaceSizeClass?
    public let verticalSizeClass: UserInterfaceSizeClass?

    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        width: CGFloat,
        height: CGFloat,
        widthClass: DeviceWidth,
        layoutConfiguration: DeviceLayoutConfiguration = .default,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?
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
    }

    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        size: CGSize,
        widthClass: DeviceWidth,
        layoutConfiguration: DeviceLayoutConfiguration = .default,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?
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
    }
}

public extension DeviceLayoutContext {
    var isPhoneLandscapeLike: Bool {
        platform == .iOS &&
            horizontalSizeClass == .compact &&
            verticalSizeClass == .regular
    }

    var isWide: Bool {
        width >= layoutConfiguration.wideWidthMinimum
    }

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
        verticalSizeClass: UserInterfaceSizeClass?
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
            verticalSizeClass: verticalSizeClass
        )
    }
}
