//
//  View+DeviceSizeContainer.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public extension View {
    func deviceSizeContainer(
        configuration: DeviceLayoutConfiguration = .default,
        platformOverride: DevicePlatform? = nil
    ) -> some View {
        environment(\.deviceLayoutConfiguration, configuration)
            .environment(\.devicePlatformOverride, platformOverride)
    }
}
