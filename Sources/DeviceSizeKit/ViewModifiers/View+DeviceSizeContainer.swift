//
//  View+DeviceSizeContainer.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public extension View {
    /// Installs DeviceSizeKit's environment values for conditional layout.
    ///
    /// Apply this near the root of a scene or preview. The optional platform
    /// override is useful for previews and tests.
    func deviceSizeContainer(
        configuration: DeviceLayoutConfiguration = .default,
        platformOverride: DevicePlatform? = nil
    ) -> some View {
        environment(\.deviceLayoutConfiguration, configuration)
            .environment(\.devicePlatformOverride, platformOverride)
    }
}
