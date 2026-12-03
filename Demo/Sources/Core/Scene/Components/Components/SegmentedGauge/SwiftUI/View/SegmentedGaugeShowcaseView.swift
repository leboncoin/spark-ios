//
//  SegmentedGaugeShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSegmentedGauge

/// The documentation page of the segmented gauge, with one section for each property.
/// The Spark segmented gauge is implemented directly by ``SegmentedGaugeShowcaseComponentView``.
struct SegmentedGaugeShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = SegmentedGaugeShowcaseModel
    typealias Code = SegmentedGaugeShowcaseCode

    // MARK: - Properties

    /// The model of the playground segmented gauge, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .segmentedGaugeTitle,
            documentationLinks: SegmentedGaugeDocumentationLinks(),
            componentView: {
                SegmentedGaugeShowcaseComponentView(model: self.model)
            },
            configurationView: {
                SegmentedGaugeShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension SegmentedGaugeShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.typePropertiesView()
        self.stylePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Title
        self.property(
            title: .segmentedGaugeIsTitleTitle,
            description: .segmentedGaugeIsTitleDescription,
            keyPath: \.isTitle,
            values: [false, true],
            valueName: Self.boolName
        )

        // Custom title
        self.property(
            title: .segmentedGaugeCustomTitleTitle,
            description: .segmentedGaugeCustomTitleDescription,
            keyPath: \.isCustomTitle,
            values: [false, true],
            valueName: Self.boolName
        )

        // Description
        self.property(
            title: .segmentedGaugeDescriptionTitle,
            description: .segmentedGaugeDescriptionDescription,
            model: Model(isTitle: false),
            keyPath: \.descriptionText,
            values: nil,
            valueName: { $0 }
        )

        // Custom description
        self.property(
            title: .segmentedGaugeCustomDescriptionTitle,
            description: .segmentedGaugeCustomDescriptionDescription,
            keyPath: \.isCustomDescription,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func typePropertiesView() -> some View {
        // Type
        self.property(
            title: .segmentedGaugeTypeTitle,
            description: .segmentedGaugeTypeDescription,
            keyPath: \.type,
            values: SegmentedGaugeDemoType.allCases,
            modifiers: { _ in [.type] }
        )

        // Custom level
        self.property(
            title: .segmentedGaugeCustomLevelTitle,
            description: .segmentedGaugeCustomLevelDescription,
            model: Model(type: .custom),
            keyPath: \.customLevel,
            values: Array(0...5),
            modifiers: { _ in [.type] }
        )

        // Custom color token
        self.property(
            title: .segmentedGaugeCustomColorTokenTitle,
            description: .segmentedGaugeCustomColorTokenDescription,
            model: Model(type: .custom),
            keyPath: \.customColorToken,
            values: nil,
            valueName: { $0.rawValue },
            modifiers: { _ in [.type] }
        )

        // Custom opacity
        self.property(
            title: .segmentedGaugeCustomOpacityTitle,
            description: .segmentedGaugeCustomOpacityDescription,
            model: Model(type: .custom),
            keyPath: \.customOpacity,
            values: nil,
            valueName: { "\($0)%" },
            modifiers: { _ in [.type] }
        )
    }

    @ViewBuilder
    func stylePropertiesView() -> some View {
        // Segments
        self.property(
            title: .segmentedGaugeSegmentsTitle,
            description: .segmentedGaugeSegmentsDescription,
            keyPath: \.segments,
            values: SegmentedGaugeSegments.allCases,
            modifiers: { _ in [.segments] }
        )

        // Size
        self.property(
            title: .segmentedGaugeSizeTitle,
            description: .segmentedGaugeSizeDescription,
            keyPath: \.size,
            values: SegmentedGaugeSize.allCases,
            modifiers: { _ in [.size] }
        )

        // Alignment
        self.property(
            title: .segmentedGaugeAlignmentTitle,
            description: .segmentedGaugeAlignmentDescription,
            keyPath: \.alignment,
            values: SegmentedGaugeAlignment.allCases,
            modifiers: { _ in [.alignment] }
        )

        // Marker
        self.property(
            title: .segmentedGaugeMarkerTitle,
            description: .segmentedGaugeMarkerDescription,
            keyPath: \.withMarker,
            values: [false, true],
            valueName: Self.boolName,
            modifiers: { _ in [.type, .withMarker] }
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
                SegmentedGaugeShowcaseComponentView(model: model.with(keyPath, value))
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
