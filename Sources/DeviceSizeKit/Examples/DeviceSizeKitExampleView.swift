//
//  DeviceSizeKitExampleView.swift
//  DeviceSizeKit
//
//  Created by Kuba Milcarz on 14/06/2026.
//

import SwiftUI

struct DeviceSizeKitExampleView: View {
    var body: some View {
        ConditionalDeviceLayout { device in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header(for: device)
                    layoutPreview(for: device)
                    contextGrid(for: device)
                }
                .padding(20)
            }
        }
    }

    private func header(for device: DeviceLayoutContext) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title(for: device))
                .font(.largeTitle.weight(.bold))

            Text("Resize the preview or switch preview variants to exercise the layout context.")
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func layoutPreview(for device: DeviceLayoutContext) -> some View {
        switch (device.platform, device.layout) {
        case (.iOS, .compact):
            stackedPreview

        case (.iPadOS, .regular) where device.isWide:
            wideTabletPreview

        case (.iPadOS, _):
            splitPreview

        case (.macOS, _):
            threeColumnPreview

        case (.visionOS, _):
            immersivePreview

        default:
            stackedPreview
        }
    }

    private var stackedPreview: some View {
        VStack(spacing: 12) {
            previewBlock("Feed", color: .blue)
            previewBlock("Detail", color: .green)
            previewBlock("Actions", color: .orange)
        }
    }

    private var splitPreview: some View {
        HStack(spacing: 12) {
            previewBlock("Sidebar", color: .blue)
                .frame(width: 140)
            previewBlock("Content", color: .green)
        }
    }

    private var wideTabletPreview: some View {
        HStack(spacing: 12) {
            previewBlock("Sidebar", color: .blue)
                .frame(width: 140)
            previewBlock("Content", color: .green)
            previewBlock("Inspector", color: .orange)
                .frame(width: 140)
        }
    }

    private var threeColumnPreview: some View {
        HStack(spacing: 12) {
            previewBlock("Navigator", color: .purple)
            previewBlock("Canvas", color: .blue)
            previewBlock("Inspector", color: .green)
        }
    }

    private var immersivePreview: some View {
        HStack(spacing: 12) {
            previewBlock("Primary", color: .cyan)
            previewBlock("Immersive", color: .indigo)
        }
    }

    private func previewBlock(_ title: String, color: Color) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(color.gradient)
            .overlay {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            .frame(minHeight: 120)
    }

    private func contextGrid(for device: DeviceLayoutContext) -> some View {
        LazyVGrid(columns: [.init(.adaptive(minimum: 140), spacing: 12)], spacing: 12) {
            metric("Platform", device.platform.exampleLabel)
            metric("Layout", device.layout.exampleLabel)
            metric("Width class", device.widthClass.exampleLabel)
            metric("Width", Int(device.width.rounded()).formatted())
            metric("Height", Int(device.height.rounded()).formatted())
            metric("Wide", device.isWide ? "Yes" : "No")
        }
    }

    private func metric(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.quaternary)
        }
    }

    private func title(for device: DeviceLayoutContext) -> String {
        if device.platform == .iPadOS && device.isWide {
            return "Wide Tablet"
        }

        return "\(device.platform.exampleLabel) \(device.layout.exampleLabel)"
    }
}

private extension DevicePlatform {
    var exampleLabel: String {
        switch self {
        case .iOS:
            "iOS"
        case .iPadOS:
            "iPadOS"
        case .macOS:
            "macOS"
        case .visionOS:
            "visionOS"
        }
    }
}

private extension DeviceLayout {
    var exampleLabel: String {
        switch self {
        case .compact:
            "Compact"
        case .regular:
            "Regular"
        }
    }
}

private extension DeviceWidth {
    var exampleLabel: String {
        switch self {
        case .compact:
            "Compact"
        case .regular:
            "Regular"
        case .wide:
            "Wide"
        }
    }
}

#Preview("Default") {
    DeviceSizeKitExampleView()
        .deviceSizeContainer()
}

#Preview("Forced iPadOS") {
    DeviceSizeKitExampleView()
        .deviceSizeContainer(platformOverride: .iPadOS)
}

#Preview("Custom Breakpoints") {
    DeviceSizeKitExampleView()
        .deviceSizeContainer(
            configuration: DeviceLayoutConfiguration(
                compactWidthUpperBound: 500,
                regularLayoutMinimumWidth: 620,
                wideWidthMinimum: 760
            )
        )
}
