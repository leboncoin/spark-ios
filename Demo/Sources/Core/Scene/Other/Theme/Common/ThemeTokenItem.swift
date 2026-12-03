//
//  ThemeTokenItem.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// A token item displayed in a theme list (card) and detailed in the inspector.
protocol ThemeTokenItem: Identifiable where ID == String {
    /// The name displayed in the card.
    var name: String { get }
    /// The details displayed in the inspector.
    var detail: ThemeTokenDetail { get }
}

/// A section of token items.
struct ThemeTokenSection<Item: ThemeTokenItem>: Identifiable {

    // MARK: - Properties

    let title: String?
    let items: [Item]

    var id: String {
        self.title ?? self.items.map(\.id).joined()
    }

    // MARK: - Initialization

    init(title: String? = nil, items: [Item]) {
        self.title = title
        self.items = items
    }
}

/// The details of a token displayed in the inspector.
struct ThemeTokenDetail {

    // MARK: - Properties

    let title: String
    let infos: [Info]
    let codeSyntaxes: [CodeSyntax]

    // MARK: - Info

    struct Info: Hashable {
        let label: String
        let icon: String
        let value: String
    }
}
