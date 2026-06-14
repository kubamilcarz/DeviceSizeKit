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
    public let horizontalSizeClass: UserInterfaceSizeClass?
    public let verticalSizeClass: UserInterfaceSizeClass?

    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        width: CGFloat,
        height: CGFloat,
        widthClass: DeviceWidth,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?
    ) {
        self.platform = platform
        self.layout = layout
        self.width = width
        self.height = height
        self.size = CGSize(width: width, height: height)
        self.widthClass = widthClass
        self.horizontalSizeClass = horizontalSizeClass
        self.verticalSizeClass = verticalSizeClass
    }

    public init(
        platform: DevicePlatform,
        layout: DeviceLayout,
        size: CGSize,
        widthClass: DeviceWidth,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?
    ) {
        self.platform = platform
        self.layout = layout
        self.width = size.width
        self.height = size.height
        self.size = size
        self.widthClass = widthClass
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
        width >= 900
    }

    func isAtLeast(_ width: CGFloat) -> Bool {
        self.width >= width
    }
}

extension DeviceLayoutContext {
    @MainActor
    static func current(
        size: CGSize,
        horizontalSizeClass: UserInterfaceSizeClass?,
        verticalSizeClass: UserInterfaceSizeClass?
    ) -> DeviceLayoutContext {
        DeviceLayoutContext(
            platform: DevicePlatform.current,
            layout: DeviceLayout.current(width: size.width, horizontalSizeClass: horizontalSizeClass),
            size: size,
            widthClass: DeviceWidth.current(width: size.width),
            horizontalSizeClass: horizontalSizeClass,
            verticalSizeClass: verticalSizeClass
        )
    }
}
