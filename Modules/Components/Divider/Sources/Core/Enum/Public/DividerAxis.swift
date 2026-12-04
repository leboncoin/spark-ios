//
//  DividerIntent.swift
//  SparkComponentDivider
//
//  Created by louis.borlee on 17/07/2024.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

import Foundation
#if os(iOS)
import UIKit
#endif

/// The axis of the divider.
public enum DividerAxis: CaseIterable {
    case horizontal
    case vertical

    // MARK: - Properties

    /// The default case. Equals to **.horizontal**.
    public static let `default`: Self = .horizontal

    #if os(iOS)
    var uikit: NSLayoutConstraint.Axis {
        switch self {
        case .horizontal: .horizontal
        case .vertical: .vertical
        }
    }
    #endif
}
