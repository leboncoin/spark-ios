//
//  ComponentShowcaseCodeModifier.swift
//  SparkDemo
//
//  Created by robin.lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// A modifier added to the code of a component.
protocol ComponentShowcaseCodeModifier {

    // MARK: - Type Alias

    associatedtype Model: ComponentShowcaseModel

    // MARK: - Methods

    func code(_ model: Model) -> String
}
