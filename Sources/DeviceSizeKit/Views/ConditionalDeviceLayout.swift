//
//  ConditionalDeviceLayout.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public struct ConditionalDeviceLayout<Content: View>: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @Environment(\.deviceLayoutConfiguration) private var layoutConfiguration
    @Environment(\.devicePlatformOverride) private var platformOverride

    private let content: (DeviceLayoutContext) -> Content

    public init(@ViewBuilder content: @escaping (DeviceLayoutContext) -> Content) {
        self.content = content
    }

    public init(@ViewBuilder content: @escaping (DevicePlatform, DeviceLayout) -> Content) {
        self.content = { context in
            content(context.platform, context.layout)
        }
    }

    public var body: some View {
        GeometryReader { geometry in
            content(
                DeviceLayoutContext.current(
                    size: geometry.size,
                    layoutConfiguration: layoutConfiguration,
                    platformOverride: platformOverride,
                    horizontalSizeClass: horizontalSizeClass,
                    verticalSizeClass: verticalSizeClass
                )
            )
        }
    }
}
