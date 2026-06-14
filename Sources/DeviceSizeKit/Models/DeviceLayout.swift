//
//  DeviceLayout.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

public enum DeviceLayout: Sendable, Equatable {
    case compact
    case regular
}

extension DeviceLayout {
    static func current(width: CGFloat, horizontalSizeClass: UserInterfaceSizeClass?) -> DeviceLayout {
        if let horizontalSizeClass {
            return horizontalSizeClass == .compact ? .compact : .regular
        }

        return width < 700 ? .compact : .regular
    }
}
