//
//  DevicePlatform.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

#if os(iOS)
import UIKit
#endif

/// The Apple platform family used when evaluating a device layout.
///
/// On iPad, `iPadOS` is detected from the runtime interface idiom because it
/// still compiles under `os(iOS)`.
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
