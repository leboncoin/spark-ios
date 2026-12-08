//
//  FileUploadPreviewShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The documentation page of the file upload preview, with one section for each property.
/// The Spark file upload preview is implemented directly by ``FileUploadPreviewShowcaseComponentView``.
struct FileUploadPreviewShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = FileUploadPreviewShowcaseModel
    typealias Code = FileUploadPreviewShowcaseCode

    // MARK: - Properties

    /// The model of the playground file upload preview, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .fileUploadPreviewTitle,
            documentationLinks: FileUploadPreviewDocumentationLinks(),
            interaction: .action,
            componentView: {
                FileUploadPreviewShowcaseComponentView(model: self.model)
            },
            configurationView: {
                FileUploadPreviewShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension FileUploadPreviewShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.statePropertiesView()
        self.progressPropertiesView()
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
        // Error
        self.property(
            title: .fileUploadPreviewErrorTitle,
            description: .fileUploadPreviewErrorDescription,
            keyPath: \.isError,
            values: [false, true],
            valueName: Self.boolName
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

    @ViewBuilder
    func progressPropertiesView() -> some View {
        // Progress bar
        self.property(
            title: .fileUploadPreviewProgressBarTitle,
            description: .fileUploadPreviewProgressBarDescription,
            keyPath: \.isProgressBar,
            values: [false, true],
            valueName: Self.boolName
        )

        // Indeterminate
        self.property(
            title: .fileUploadPreviewIndeterminateTitle,
            description: .fileUploadPreviewIndeterminateDescription,
            model: Model(isProgressBar: true),
            keyPath: \.isIndeterminate,
            values: [true, false],
            valueName: Self.boolName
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
                FileUploadPreviewShowcaseComponentView(model: model.with(keyPath, value))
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
