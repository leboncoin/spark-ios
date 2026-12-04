//
//  ColorToken.swift
//  SparkTheming
//
//  Created by robin.lemaire on 05/09/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit
#endif
import SwiftUI

// MARK: - Token

// sourcery: AutoMockable
public protocol ColorToken: Hashable, Equatable {
    #if os(iOS)
    var uiColor: UIColor { get }
    #endif
    var color: Color { get }
}

// MARK: - Extension

public extension ColorToken {
    static var clear: any ColorToken {
        return ColorTokenClear()
    }
}

public extension ColorToken {

    #if os(iOS)
    var cgColor: CGColor {
        self.uiColor.cgColor
    }
    #endif

    func opacity(_ opacity: CGFloat) -> any ColorToken {
        return OpacityColorToken(
            colorToken: self,
            opacity: opacity
        )
    }
}

// MARK: - Hashable & Equatable

public extension ColorToken {

    func hash(into hasher: inout Hasher) {
        hasher.combine(self.color)
    }

    func equals(_ other: any ColorToken) -> Bool {
        return self.color == other.color
    }

    static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.equals(rhs)
    }
}

// MARK: - Optional Extension

public extension Optional where Wrapped == any ColorToken {

    func equals(_ other: (any ColorToken)?) -> Bool {
        return switch (self, other) {
        case (.none, .none): true
        case (.none, .some), (.some, .none): false
        case (let lhs?, let rhs?): lhs.equals(rhs)
        }
    }
}

// MARK: - Clear Token

@_spi(SI_SPI) public struct ColorTokenClear: ColorToken {
    #if os(iOS)
    public let uiColor: UIColor = .clear
    #endif
    public let color: Color = .clear

    public init() {
    }
}

// MARK: - Opacity Token

fileprivate struct OpacityColorToken: ColorToken {
    static func == (lhs: OpacityColorToken, rhs: OpacityColorToken) -> Bool {
        return lhs.colorToken.equals(rhs.colorToken) &&
        lhs.opacity == rhs.opacity
    }

    let colorToken: any ColorToken
    let opacity: CGFloat

    #if os(iOS)
    var uiColor: UIColor {
        return self.colorToken.uiColor.withAlphaComponent(self.opacity)
    }
    #endif
    var color: Color {
        return self.colorToken.color.opacity(self.opacity)
    }
}
