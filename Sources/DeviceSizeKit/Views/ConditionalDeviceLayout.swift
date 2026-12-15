//
//  ConditionalDeviceLayout.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

/// Builds SwiftUI content from a `DeviceLayoutContext` derived from the current container.
public struct ConditionalDeviceLayout<Content: View>: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @Environment(\.deviceLayoutConfiguration) private var layoutConfiguration
    @Environment(\.devicePlatformOverride) private var platformOverride

    @State private var hingeStatus: DeviceHingeStatus?

    private let content: (DeviceLayoutContext) -> Content

    /// Creates a layout container whose content receives the full device context.
    public init(@ViewBuilder content: @escaping (DeviceLayoutContext) -> Content) {
        self.content = content
    }

    /// Creates a layout container for callers that only need platform and layout.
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
                    verticalSizeClass: verticalSizeClass,
                    hingeStatus: hingeStatus
                )
            )
        }
        .modifier(DeviceHingeStatusObserver(status: $hingeStatus))
    }
}
