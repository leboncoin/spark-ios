//
//  ComponentLinks.swift
//  SparkDemo
//
//  Created by robin.lemaire on 20/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

protocol ComponentLinks {

    // MARK: - Properties

    var figmaLink: String? { get }
    var documentationLink: String? { get }

    // MARK: - Initialization

    init()
}

extension ComponentLinks {

    // MARK: - Methods

    func showLinks() -> Bool {
        self.figmaLink != nil || self.documentationLink != nil
    }

    func links() -> [String?] {
        return [
            self.documentationLink,
            self.figmaLink
        ]
    }
}
