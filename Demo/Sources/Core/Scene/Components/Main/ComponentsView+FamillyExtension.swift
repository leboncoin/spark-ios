//
//  ComponentsView+FamillyExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 19/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

extension ComponentsView {

    enum Familly: String, CaseIterable, Hashable {
        case all
        case action
        case dataInput
        case indicator
        case layout
        case navigation
        case other
        case overlays
        case visualAsset
        case style

        // MARK: - Properties

        var icon: String {
            return switch self {
            case .all: "square.grid.2x2"
            case .action: "hand.tap"
            case .dataInput: "keyboard"
            case .indicator: "gauge.with.dots.needle.50percent"
            case .layout: "rectangle.3.group"
            case .navigation: "arrow.left.arrow.right"
            case .other: "ellipsis.circle"
            case .overlays: "square.stack"
            case .visualAsset: "photo"
            case .style: "paintpalette"
            }
        }

        var name: String {
            return switch self {
            case .all: .famillyAll
            case .action: .famillyAction
            case .dataInput: .famillyDataInput
            case .indicator: .famillyIndicator
            case .layout: .famillyLayout
            case .navigation: .famillyNavigation
            case .other: .famillyOther
            case .overlays: .famillyOverlays
            case .visualAsset: .famillyVisualAsset
            case .style: .famillyStyle
            }
        }
    }
}
