//
//  ComponentShowcaseModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The values used to display a component in the documentation page.
@Observable
class ComponentShowcaseModel: Identifiable, ComponentShowcaseModelCopyable {

    // MARK: - Global Properties

    let id = UUID().uuidString
    var theme = DemoThemes.shared.mainTheme
    var isEnabled = ShowShowcaseBool()

    // MARK: - Accessibility Properties

    var accessibilityLabel = ShowShowcaseString()
    var accessibilityValue = ShowShowcaseString()
    var accessibilityHint = ShowShowcaseString()
    var accessibilityLargeContentTitle = ShowShowcaseString()

    // MARK: - Size Properties

    var isMinWidth = ShowShowcaseBool()
    var width = ShowShowcaseSize(name: "Width")
    var isFixHeight = ShowShowcaseBool()
    var height = ShowShowcaseSize(name: "Height")

    // MARK: - Initialization

    required init() {
    }

    // MARK: - Methods

    func random() {
        // To override by model
    }

    /// Copy the values of the model.
    /// To override by model (calling super) to copy the component values.
    func copy(from model: ComponentShowcaseModel) {
        self.theme = model.theme
        self.isEnabled = model.isEnabled
        self.accessibilityLabel = model.accessibilityLabel
        self.accessibilityValue = model.accessibilityValue
        self.accessibilityHint = model.accessibilityHint
        self.accessibilityLargeContentTitle = model.accessibilityLargeContentTitle
        self.isMinWidth = model.isMinWidth
        self.width = model.width
        self.isFixHeight = model.isFixHeight
        self.height = model.height
    }
}

// MARK: - Copyable

protocol ComponentShowcaseModelCopyable: AnyObject {
    init()
    func copy(from model: ComponentShowcaseModel)
}

extension ComponentShowcaseModelCopyable where Self: ComponentShowcaseModel {

    /// Return a copy of the model.
    func copy() -> Self {
        let model = Self()
        model.copy(from: self)
        return model
    }

    /// Return a copy of the model with the value set on the property.
    func with<Value>(_ keyPath: WritableKeyPath<Self, Value>, _ value: Value) -> Self {
        var model = self.copy()
        model[keyPath: keyPath] = value
        return model
    }
}

// MARK: - Sub

protocol ShowShowcase {
    var showInShowcase: Bool { get set }
}

struct ShowShowcaseBool: ShowShowcase {

    // MARK: - Properties

    var showInShowcase = false
    var value = true
}

struct ShowShowcaseString: ShowShowcase {

    // MARK: - Properties

    var showInShowcase = false
    var value = ""
}

struct ShowShowcaseSize: Identifiable, ShowShowcase {

    // MARK: - Properties

    var id: String { self.name }
    var name: String

    var showInShowcase = false

    var text = ""
    var minText = ""
    var maxText = ""
    var infinite = false
    var alignment: StackAlignment = .center

    // MARK: - Initialization

    init(name: String) {
        self.name = name
    }

    // MARK: - Getter

    func value() -> CGFloat? {
        return self.text.cgFloat
    }

    func minValue() -> CGFloat? {
        return self.minText.cgFloat
    }

    func maxValue() -> CGFloat? {
        guard !self.infinite else {
            return .infinity
        }

        return self.maxText.cgFloat
    }
}
