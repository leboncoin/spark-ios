//
//  TextFieldAddonsConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 11/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI

struct TextFieldAddonsConfigurationView: ConfigurationUIViewable {

    // MARK: - Type Alias

    typealias Configuration = TextFieldAddonsConfiguration
    typealias ComponentUIView = TextFieldAddonsUIView

    // MARK: - Properties

    var configuration: Binding<Configuration>
    let componentImplementationViewRepresentable: ComponentImplementationRepresentable

    // MARK: - Initialization

    init(
        configuration: Binding<Configuration>,
        componentImplementationViewRepresentable: ComponentImplementationRepresentable
    ) {
        self.configuration = configuration
        self.componentImplementationViewRepresentable = componentImplementationViewRepresentable
    }

    // MARK: - View

    var body: some View {
        ComponentConfigurationView(
            configuration: self.configuration,
            componentView: { self.componentImplementationViewRepresentable },
            mainItemsView: {
                TextFieldCommonConfigurationView(
                    configuration: self.configuration
                )
            },
            otherSectionItemsView: {
                self.otherSectionItemsView()
            }
        )
    }

    @ViewBuilder
    private func otherSectionItemsView() -> some View {
        // Left & Right View
        TextFieldCommonContentSideConfigurationView(
            configuration: self.configuration
        )

        // Left & Right Addons
        ForEach(TextFieldContentSide.allCases, id: \.self) { contentSide in
            let contentType = switch contentSide {
            case .left: self.configuration.leftAddonContentType
            case .right: self.configuration.rightAddonContentType
            }

            let isPadding = switch contentSide {
            case .left: self.configuration.isLeftAddonPadding
            case .right: self.configuration.isRightAddonPadding
            }

            Section("\(contentSide.name) Addon") {
                EnumConfigurationItemView(
                    name: "\(contentSide.name) view",
                    values: TextFieldSideViewContentType.allCases,
                    selectedValue: contentType
                )

                ToggleConfigurationItemView(
                    name: "is padding on \(contentSide.name) addons",
                    isOn: isPadding
                )
            }
        }
    }
}
#endif
