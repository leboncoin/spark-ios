//
//  Framework.swift
//  SparkDemo
//
//  Created by robin.lemaire on 11/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

enum Framework: String, CaseIterable, Hashable {
    case swiftUI
    case uiKit

    // MARK: - Static Properties

    /// UIKit is not available on macOS.
    static var allCases: [Framework] {
        OperatingSystem.value(iOS: [.swiftUI, .uiKit], macOS: [.swiftUI])
    }

    // MARK: - Properties

    var isSwiftUI: Bool {
        self == .swiftUI
    }

    var isUIKit: Bool {
        self == .uiKit
    }

    var name: String {
        return switch self {
        case .uiKit: "UIKit"
        case .swiftUI: OperatingSystem.value(iOS: "SwiftUI", macOS: String.components)
        }
    }

    var icon: String {
        return switch self {
        case .uiKit: "u.circle"
        case .swiftUI: OperatingSystem.value(iOS: "s.circle", macOS: "shippingbox")
        }
    }
}
