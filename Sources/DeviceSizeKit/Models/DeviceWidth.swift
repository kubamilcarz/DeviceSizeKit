//
//  DeviceWidth.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import CoreGraphics

public enum DeviceWidth: Sendable, Equatable {
    case compact
    case regular
    case wide
}

extension DeviceWidth {
    static func current(width: CGFloat) -> DeviceWidth {
        switch width {
        case ..<600:
            .compact
        case ..<900:
            .regular
        default:
            .wide
        }
    }
}
