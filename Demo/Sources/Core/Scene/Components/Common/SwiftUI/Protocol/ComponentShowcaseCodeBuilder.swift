//
//  ComponentShowcaseCodeBuilder.swift
//  SparkDemo
//
//  Created by robin.lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// Build the code to implement a component from a model.
protocol ComponentShowcaseCodeBuilder {

    // MARK: - Type Alias

    associatedtype Model: ComponentShowcaseModel
    associatedtype Modifier: ComponentShowcaseCodeModifier where Modifier.Model == Model

    // MARK: - Methods

    static func code(_ model: Model, modifiers: [Modifier]) -> String
}
