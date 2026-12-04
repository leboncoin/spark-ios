//
//  ProgressTrackerShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The documentation page of the progress tracker, with one section for each property.
/// The Spark progress tracker is implemented directly by ``ProgressTrackerShowcaseComponentView``.
struct ProgressTrackerShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = ProgressTrackerShowcaseModel
    typealias Code = ProgressTrackerShowcaseCode

    // MARK: - Properties

    /// The model of the playground progress tracker, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .progressTrackerTitle,
            documentationLinks: ProgressTrackerDocumentationLinks(),
            componentView: {
                ProgressTrackerShowcaseComponentView(model: self.model)
            },
            configurationView: {
                ProgressTrackerShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension ProgressTrackerShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.stylePropertiesView()
        self.indicatorPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Show label
        self.property(
            title: .progressTrackerShowLabelTitle,
            description: .progressTrackerShowLabelDescription,
            keyPath: \.showLabel,
            values: [true, false],
            valueName: Self.boolName
        )

        // Number of pages
        self.property(
            title: .progressTrackerNumberOfPagesTitle,
            description: .progressTrackerNumberOfPagesDescription,
            model: Model(currentPageIndex: 0),
            keyPath: \.numberOfPages,
            values: [2, 3, 4, 5]
        )

        // Current page
        self.property(
            title: .progressTrackerCurrentPageTitle,
            description: .progressTrackerCurrentPageDescription,
            keyPath: \.currentPageIndex,
            values: [0, 1, 2]
        )

        // Content type
        self.property(
            title: .progressTrackerContentTypeTitle,
            description: .progressTrackerContentTypeDescription,
            keyPath: \.contentType,
            values: ProgressTrackerContentType.allCases,
            modifiers: { _ in [.contentType] }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Intent
        self.property(
            title: .progressTrackerIntentTitle,
            description: .progressTrackerIntentDescription,
            keyPath: \.intent,
            values: ProgressTrackerIntent.allCases
        )

        // Variant
        self.property(
            title: .progressTrackerVariantTitle,
            description: .progressTrackerVariantDescription,
            keyPath: \.variant,
            values: ProgressTrackerVariant.allCases
        )

        // Size
        self.property(
            title: .progressTrackerSizeTitle,
            description: .progressTrackerSizeDescription,
            keyPath: \.size,
            values: ProgressTrackerSize.allCases
        )

        // Orientation
        self.property(
            title: .progressTrackerOrientationTitle,
            description: .progressTrackerOrientationDescription,
            keyPath: \.orientation,
            values: ProgressTrackerOrientation.allCases
        )

        // Use full width
        self.property(
            title: .progressTrackerUseFullWidthTitle,
            description: .progressTrackerUseFullWidthDescription,
            model: Model(orientation: .horizontal),
            keyPath: \.useFullWidth,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.useFullWidth] }
        )
    }

    @ViewBuilder
    func indicatorPropertiesView() -> some View {
        // Completed indicator icon
        self.property(
            title: .progressTrackerCompletedIndicatorIconTitle,
            description: .progressTrackerCompletedIndicatorIconDescription,
            model: Model(currentPageIndex: 2),
            keyPath: \.completedIndicatorIcon,
            values: [nil, .check, .starFill],
            valueName: { $0?.rawValue ?? .showcaseNone },
            modifiers: { _ in [.completedIndicatorImage] }
        )

        // Current indicator icon
        self.property(
            title: .progressTrackerCurrentIndicatorIconTitle,
            description: .progressTrackerCurrentIndicatorIconDescription,
            keyPath: \.currentPageIndicatorIcon,
            values: [nil, .check, .starFill],
            valueName: { $0?.rawValue ?? .showcaseNone },
            modifiers: { $0.currentPageIndicatorIcon != nil ? [.currentPageIndicatorImage] : [] }
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Interaction state
        self.property(
            title: .progressTrackerInteractionStateTitle,
            description: .progressTrackerInteractionStateDescription,
            keyPath: \.interactionState,
            values: ProgressTrackerInteractionState.allCases,
            modifiers: { _ in [.interactionState] }
        )

        // Disabled page
        self.property(
            title: .progressTrackerDisabledPageTitle,
            description: .progressTrackerDisabledPageDescription,
            keyPath: \.disabledPageIndex,
            values: [nil, 0, 2],
            valueName: { $0.map { "\($0)" } ?? .showcaseNone },
            modifiers: { $0.disabledPageIndex != nil ? [.disabledPage] : [] }
        )

        // Enabled
        self.property(
            title: .showcaseEnabledTitle,
            description: .showcaseEnabledDescription,
            keyPath: \.isEnabled.value,
            values: [true, false],
            valueName: Self.boolName,
            modifiers: { _ in [.isEnabled] }
        )
    }

    // MARK: - Property

    /// - Parameters:
    ///   - model: The model with the other required properties set.
    ///   - keyPath: The documented property.
    ///   - values: All the values displayed side by side. If *nil*, only the selected value is displayed.
    ///   - modifiers: The modifiers added in the code.
    func property<Value: Hashable>(
        title: String,
        description: String,
        model: Model = .init(),
        keyPath: WritableKeyPath<Model, Value>,
        values: [Value]?,
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        modifiers: @escaping (Model) -> [Code.Modifier] = { _ in [] }
    ) -> some View {
        ComponentShowcasePropertyView(
            title: title,
            description: description,
            value: model[keyPath: keyPath],
            values: { values ?? [$0] },
            valueName: valueName,
            componentView: { value in
                ProgressTrackerShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }

    static func boolName(_ value: Bool) -> String {
        value ? .yes : .no
    }
}
