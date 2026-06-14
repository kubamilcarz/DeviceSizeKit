//
//  DeviceLayoutEnvironmentValues.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public extension EnvironmentValues {
    @Entry var deviceLayoutConfiguration: DeviceLayoutConfiguration = .default
    @Entry var devicePlatformOverride: DevicePlatform?
}
