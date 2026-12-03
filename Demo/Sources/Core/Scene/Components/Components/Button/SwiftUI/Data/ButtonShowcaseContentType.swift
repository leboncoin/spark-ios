//
//  ButtonShowcaseContentType.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The content of the button displayed in the documentation page.
enum ButtonShowcaseContentType: String, CaseIterable {
    case title
    case titleAndImage
    case image

    // MARK: - Properties

    static let `default`: Self = .titleAndImage

    var isTitle: Bool {
        self != .image
    }

    var isImage: Bool {
        self != .title
    }
}
