//
//  DeviceLayout.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

/// A coarse layout mode intended for high-level view branching.
public enum DeviceLayout: Sendable, Equatable {
    case compact
    case regular
}

extension DeviceLayout {
    static func current(
        width: CGFloat,
        horizontalSizeClass: UserInterfaceSizeClass?,
        configuration: DeviceLayoutConfiguration = .default
    ) -> DeviceLayout {
        if let horizontalSizeClass {
            return horizontalSizeClass == .compact ? .compact : .regular
        }

        return width < configuration.regularLayoutMinimumWidth ? .compact : .regular
    }
}
