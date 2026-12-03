//
//  OperatingSystem.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

/// The operating system on which the demo app is running.
enum OperatingSystem {
    case iOS
    case macOS

    // MARK: - Properties

    /// The current operating system.
    static let current: Self = {
        #if os(macOS)
        return .macOS
        #else
        return .iOS
        #endif
    }()

    var isIOS: Bool {
        self == .iOS
    }

    var isMacOS: Bool {
        self == .macOS
    }

    // MARK: - Methods

    /// Returns the value matching the current operating system.
    static func value<T>(iOS: T, macOS: T) -> T {
        return switch self.current {
        case .iOS: iOS
        case .macOS: macOS
        }
    }
}
