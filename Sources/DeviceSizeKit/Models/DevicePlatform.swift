//
//  DevicePlatform.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

#if os(iOS)
import UIKit
#endif

public enum DevicePlatform: Sendable, Equatable {
    case iOS
    case iPadOS
    case macOS
    case visionOS
}

extension DevicePlatform {
    @MainActor
    static var current: DevicePlatform {
        #if os(visionOS)
        .visionOS
        #elseif os(macOS)
        .macOS
        #elseif os(iOS)
        UIDevice.current.userInterfaceIdiom == .pad ? .iPadOS : .iOS
        #else
        .iOS
        #endif
    }
}
