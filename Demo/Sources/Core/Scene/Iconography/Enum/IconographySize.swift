//
//  IconographySize.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/09/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

enum IconographySize: CGFloat, CaseIterable, Hashable {
    case xSmall = 16
    case small = 24
    case medium = 32
    case large = 48
    case xLarge = 64

    // MARK: - Properties

    var name: String {
        return switch self {
        case .xSmall: .iconographySizeExtraSmall
        case .small: .iconographySizeSmall
        case .medium: .iconographySizeMedium
        case .large: .iconographySizeLarge
        case .xLarge: .iconographySizeExtraLarge
        }
    }
}
