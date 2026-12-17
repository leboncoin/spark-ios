//
//  ComponentShowcasePropertyView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The documentation of one property of a component:
/// - the title and an optional description,
/// - the component displayed with all the possible values of the property, side by side.
///
/// A tap on a value selects it and displays the code of the property
/// in the right panel of the ``ComponentShowcaseView``.
struct ComponentShowcasePropertyView<
    Value: Hashable,
    ComponentView: View
>: View {

    // MARK: - Properties

    @Environment(\.showcaseSelectedCodeID) private var selectedCodeID

    let title: String
    let description: String?

    @State private var value: Value

    private let values: (Value) -> [Value]
    private let valueName: (Value) -> String
    private let componentView: (Value) -> ComponentView
    private let code: (Value) -> String
    private let componentMaxWidth: CGFloat

    // MARK: - Initialization

    /// - Parameters:
    ///   - title: The title of the property.
    ///   - description: The optional description of the purpose of the property.
    ///   - value: The default selected value.
    ///   - values: All the possible values displayed side by side (from the selected value).
    ///   - valueName: The name of a value, displayed below the component.
    ///   - componentView: The component with the value.
    ///   - code: The code to implement the property with the value, displayed in the right panel.
    ///   - componentMaxWidth: The maximum width of the component. Increase it for a wide configuration (ex: many items on one line).
    init(
        title: String,
        description: String? = nil,
        value: Value,
        values: @escaping (Value) -> [Value],
        valueName: @escaping (Value) -> String = { String(describing: $0) },
        @ViewBuilder componentView: @escaping (Value) -> ComponentView,
        code: @escaping (Value) -> String,
        componentMaxWidth: CGFloat = .showcaseScrollComponentMaxWidth
    ) {
        self.title = title
        self.description = description
        self._value = State(initialValue: value)
        self.values = values
        self.valueName = valueName
        self.componentView = componentView
        self.code = code
        self.componentMaxWidth = componentMaxWidth
    }

    // MARK: - View

    var body: some View {
        ComponentShowcaseSectionView(
            title: self.title,
            description: self.description
        ) {
            ScrollView(.horizontal) {
                HStack(alignment: .top, spacing: .medium) {
                    ForEach(self.values(self.value), id: \.self) { value in
                        self.valueView(value)
                    }
                }
                .padding(.all, .xSmall)
            }
            .scrollIndicators(.hidden)
            .animation(.default, value: self.value)
        }
        .preference(
            key: ComponentShowcaseCodePreferenceKey.self,
            value: [.init(
                title: self.title,
                code: self.code(self.value),
                value: String(describing: self.value)
            )]
        )
    }

    // MARK: - Value View

    private func valueView(_ value: Value) -> some View {
        let isSelected = self.selectedCodeID.wrappedValue == self.title && self.value == value

        return VStack(spacing: .small) {
            self.componentView(value)
                .showcaseComponentMaxWidth(self.componentMaxWidth)
                .padding(.all, .large)
                .frame(minWidth: 100, minHeight: 100)
                .background(Color.demoSecondaryGroupedBackground)
                .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
                .overlay {
                    RoundedRectangle(cornerRadius: Radius.medium.rawValue)
                        .strokeBorder(
                            isSelected ? Color.accentColor : Color.secondary.opacity(0.25),
                            lineWidth: isSelected ? 2 : 1
                        )
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    self.value = value
                    self.selectedCodeID.wrappedValue = self.title
                }

            Text(self.valueName(value))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }
}
