//
//  DeviceLayoutEnvironmentValues.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public extension EnvironmentValues {
    /// The breakpoint configuration used by `ConditionalDeviceLayout`.
    @Entry var deviceLayoutConfiguration: DeviceLayoutConfiguration = .default

    /// An optional platform value used instead of runtime platform detection.
    @Entry var devicePlatformOverride: DevicePlatform?
}
