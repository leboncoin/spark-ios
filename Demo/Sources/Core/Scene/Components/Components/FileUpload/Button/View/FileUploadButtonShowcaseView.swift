//
//  FileUploadButtonShowcaseView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentFileUpload

/// The documentation page of the file upload button, with one section for each property.
/// The Spark file upload button is implemented directly by ``FileUploadButtonShowcaseComponentView``.
struct FileUploadButtonShowcaseView: View {

    // MARK: - Type Alias

    typealias Model = FileUploadButtonShowcaseModel
    typealias Code = FileUploadButtonShowcaseCode

    // MARK: - Properties

    /// The model of the playground file upload button, updated from the configuration sheet.
    @State private var model = Model()

    // MARK: - View

    var body: some View {
        ComponentShowcaseView(
            name: .fileUploadButtonTitle,
            documentationLinks: FileUploadButtonDocumentationLinks(),
            componentView: {
                FileUploadButtonShowcaseComponentView(model: self.model)
            },
            configurationView: {
                FileUploadButtonShowcaseConfigurationView(model: self.model)
            },
            propertiesView: {
                self.propertiesView()
            }
        )
    }
}

// MARK: - Properties View

private extension FileUploadButtonShowcaseView {

    @ViewBuilder
    func propertiesView() -> some View {
        self.contentPropertiesView()
        self.photosPropertiesView()
        self.filesPropertiesView()
        self.statePropertiesView()
    }

    @ViewBuilder
    func contentPropertiesView() -> some View {
        // Title
        self.property(
            title: .fileUploadButtonTextTitle,
            description: .fileUploadButtonTextDescription,
            keyPath: \.title,
            values: ["Upload file", ""],
            valueName: { $0.isEmpty ? .showcaseNone : $0 }
        )

        // Icon
        self.property(
            title: .fileUploadButtonIconTitle,
            description: .fileUploadButtonIconDescription,
            keyPath: \.icon,
            values: [nil, .export],
            valueName: { $0?.rawValue ?? .showcaseNone }
        )
    }

    @ViewBuilder
    func photosPropertiesView() -> some View {
        // Photo types
        self.property(
            title: .fileUploadButtonPhotoTypesTitle,
            description: .fileUploadButtonPhotoTypesDescription,
            keyPath: \.photoTypes,
            values: FileUploadPhotoType.allCases
        )

        // Photo selection behavior
        self.property(
            title: .fileUploadButtonPhotoSelectionBehaviorTitle,
            description: .fileUploadButtonPhotoSelectionBehaviorDescription,
            keyPath: \.photoSelectionBehavior,
            values: FileUploadPhotoSelectionBehavior.allCases
        )

        // Photo max selection count
        self.property(
            title: .fileUploadButtonPhotoMaxSelectionCountTitle,
            description: .fileUploadButtonPhotoMaxSelectionCountDescription,
            keyPath: \.photoMaxSelectionCount,
            values: nil
        )
    }

    @ViewBuilder
    func filesPropertiesView() -> some View {
        // File types
        self.property(
            title: .fileUploadButtonFileTypesTitle,
            description: .fileUploadButtonFileTypesDescription,
            keyPath: \.fileTypes,
            values: FileUploadFileType.allCases
        )

        // File allows multiple selection
        self.property(
            title: .fileUploadButtonFileAllowsMultipleSelectionTitle,
            description: .fileUploadButtonFileAllowsMultipleSelectionDescription,
            keyPath: \.fileAllowsMultipleSelection,
            values: [false, true],
            valueName: Self.boolName
        )
    }

    @ViewBuilder
    func statePropertiesView() -> some View {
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
                FileUploadButtonShowcaseComponentView(model: model.with(keyPath, value))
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
