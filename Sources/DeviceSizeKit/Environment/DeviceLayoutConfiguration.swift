//
//  DeviceLayoutConfiguration.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import CoreGraphics

public struct DeviceLayoutConfiguration: Sendable, Equatable {
    public static let `default` = Self()

    public var compactWidthUpperBound: CGFloat
    public var regularLayoutMinimumWidth: CGFloat
    public var wideWidthMinimum: CGFloat

    public init(
        compactWidthUpperBound: CGFloat = 600,
        regularLayoutMinimumWidth: CGFloat = 700,
        wideWidthMinimum: CGFloat = 900
    ) {
        self.compactWidthUpperBound = compactWidthUpperBound
        self.regularLayoutMinimumWidth = regularLayoutMinimumWidth
        self.wideWidthMinimum = wideWidthMinimum
    }
}
