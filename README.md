# DeviceSizeKit

DeviceSizeKit is a small SwiftUI package for building conditional layouts from a single device context. It keeps branching code readable while still exposing width, height, platform, size classes, and configurable breakpoints.

## Requirements

- Swift 6
- iOS 17+
- macOS 14+
- visionOS 1+

## Installation

Add DeviceSizeKit as a Swift Package dependency:

```swift
.package(url: "https://github.com/kubamilcarz/DeviceSizeKit.git", from: "0.1.0")
```

## Quick Start

Install the package environment near the root of your scene or feature:

```swift
import DeviceSizeKit
import SwiftUI

@main
struct ExampleApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .deviceSizeContainer()
        }
    }
}
```

Then branch layout from the context object:

```swift
ConditionalDeviceLayout { device in
    switch (device.platform, device.layout) {
    case (.iOS, .compact):
        PhoneView()

    case (.iPadOS, .regular) where device.isAtLeast(900):
        WideTabletView()

    case (.macOS, _):
        MacView()

    default:
        DefaultView()
    }
}
```

If you only need the platform and coarse layout, use the lightweight overload:

```swift
ConditionalDeviceLayout { platform, layout in
    if platform == .iPadOS && layout == .regular {
        TabletView()
    } else {
        CompactView()
    }
}
```

## Configuration

`deviceSizeContainer()` installs DeviceSizeKit's environment values with the default breakpoints:

```swift
RootView()
    .deviceSizeContainer()
```

You can override breakpoints for a subtree:

```swift
RootView()
    .deviceSizeContainer(
        configuration: DeviceLayoutConfiguration(
            compactWidthUpperBound: 600,
            regularLayoutMinimumWidth: 700,
            wideWidthMinimum: 900
        )
    )
```

For previews and tests, you can also force the platform:

```swift
RootView()
    .deviceSizeContainer(platformOverride: .iPadOS)
```

On Apple platforms, iPadOS still compiles under `os(iOS)`, so `DevicePlatform.iPadOS` is derived from the runtime interface idiom rather than a compile-time `#if os(iPadOS)` check.

## Foldable devices (iPhone Duo)

`DeviceLayoutContext.hingeStatus` reports `.closed`, `.partiallyOpen`, or `.fullyOpen` on devices with a hinge. It is `nil` on devices without one, and on OS versions before iOS 27.1.

Layout still comes from size classes and width, so the same code works on the outer and inner displays. Use `hingeStatus` only for effects that follow the fold, not to choose a layout. On iPhone Duo `platform` stays `.iOS` on both displays, so don't treat `.iOS` as meaning a small screen.

Building with the hinge observer requires the Xcode 27.1 SDK.

## Core API

- `ConditionalDeviceLayout` builds SwiftUI content from the current `DeviceLayoutContext`.
- `DeviceLayoutContext` contains platform, layout, width, height, size, width bucket, size classes, and hinge status.
- `DevicePlatform` represents `.iOS`, `.iPadOS`, `.macOS`, and `.visionOS`.
- `DeviceLayout` provides coarse `.compact` and `.regular` layout modes.
- `DeviceWidth` provides configurable `.compact`, `.regular`, and `.wide` width buckets.
- `DeviceLayoutConfiguration` controls the breakpoints used to derive layout and width values.
- `.deviceSizeContainer(...)` bootstraps the environment values used by `ConditionalDeviceLayout`.

## Previews

The package includes a small preview fixture at:

```text
Sources/DeviceSizeKit/Examples/DeviceSizeKitExampleView.swift
```

It demonstrates the default configuration, a forced iPadOS platform, and custom breakpoints.

## Testing

Run the package tests:

```bash
swift test
```

To verify the iOS branch and SwiftUI integration:

```bash
xcodebuild build -scheme DeviceSizeKit -destination 'generic/platform=iOS Simulator'
```
