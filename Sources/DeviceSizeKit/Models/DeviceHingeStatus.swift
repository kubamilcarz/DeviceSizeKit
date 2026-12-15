//
//  DeviceHingeStatus.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 15/12/2026.
//

import SwiftUI

/// The fold state of a foldable device such as iPhone Duo.
///
/// This value is `nil` on `DeviceLayoutContext` when the device has no hinge,
/// when the OS predates the hinge API (iOS 27.1), or before the first update.
///
/// Use it for effects that follow the fold. Do not use it for layout: Apple
/// recommends size classes, `ArrangementView`, and `ReservedRegion` for that.
public enum DeviceHingeStatus: Sendable, Equatable {
    case closed
    case partiallyOpen
    case fullyOpen
}

@available(iOS 27.1, macOS 27.1, visionOS 27.1, *)
extension DeviceHingeStatus {
    init?(_ status: DeviceHinge.Status?) {
        switch status {
        case .some(.closed): self = .closed
        case .some(.partiallyOpen): self = .partiallyOpen
        case .some(.fullyOpen): self = .fullyOpen
        default: return nil
        }
    }
}

struct DeviceHingeStatusObserver: ViewModifier {
    @Binding var status: DeviceHingeStatus?

    func body(content: Content) -> some View {
        if #available(iOS 27.1, macOS 27.1, visionOS 27.1, *) {
            content.onHingeChange { _, newContext in
                status = DeviceHingeStatus(newContext.hinge?.status)
            }
        } else {
            content
        }
    }
}
