//
//  TabShowcaseContentType.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The content of the tab items displayed in the documentation page.
enum TabShowcaseContentType: String, CaseIterable {
    case text
    case textAndIcon
    case icon

    // MARK: - Properties

    static let `default`: Self = .text

    var isText: Bool {
        self != .icon
    }

    var isIcon: Bool {
        self != .text
    }
}
