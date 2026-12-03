//
//  IconographyFilter.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/09/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

enum IconographyFilter: String, CaseIterable, Hashable {
    case all
    case criteria
    case global

    // MARK: - Properties

    var name: String {
        return switch self {
        case .all: .iconographyFilterAll
        case .criteria: .iconographyFilterCriteria
        case .global: .iconographyFilterGlobal
        }
    }

    var icon: String {
        return switch self {
        case .all: "square.grid.2x2"
        case .criteria: "line.3.horizontal.decrease.circle"
        case .global: "globe"
        }
    }
}
