//
//  BottomSheetShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkComponentBottomSheet

/// The documentation page of the bottom sheet, with one section for each property.
/// The Spark bottom sheet is implemented directly by ``BottomSheetShowcaseComponentView``.
struct BottomSheetShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = BottomSheetShowcaseModel
    typealias Code = BottomSheetShowcaseCode

    // MARK: - Properties

    /// The model of the playground bottom sheet, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .bottomSheetTitle,
            documentationLinks: BottomSheetDocumentationLinks(),
            componentView: {
                BottomSheetShowcaseComponentView(model: self.model)
            },
            configurationView: {
                BottomSheetShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension BottomSheetShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Content
        self.property(
            title: .bottomSheetContentTitle,
            description: .bottomSheetContentDescription,
            keyPath: \.contentType,
            values: BottomSheetContentType.allCases,
            valueName: { $0.description },
            modifiers: { _ in [.presentationDetents] }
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
                BottomSheetShowcaseComponentView(model: model.with(keyPath, value))
            },
            code: { value in
                let model = model.with(keyPath, value)
                return Code.code(model, modifiers: modifiers(model))
            }
        )
    }
}
