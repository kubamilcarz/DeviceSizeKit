//
//  DeviceWidth.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import CoreGraphics

/// A configurable width bucket derived from the current container width.
public enum DeviceWidth: Sendable, Equatable {
    case compact
    case regular
    case wide
}

extension DeviceWidth {
    static func current(
        width: CGFloat,
        configuration: DeviceLayoutConfiguration = .default
    ) -> DeviceWidth {
        switch width {
        case ..<configuration.compactWidthUpperBound:
            .compact
        case ..<configuration.wideWidthMinimum:
            .regular
        default:
            .wide
        }
    }
}
