//
//  RadioCardComponentView.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSelectionControls

// MARK: - View

typealias RadioCardComponentView = ComponentViewable<
    RadioCardConfiguration,
    RadioCardImplementationView,
    RadioCardConfigurationView,
    RadioCardExtraTools
>

extension RadioCardComponentView {
    init() {
        self.init(style: .alone, styles: [.alone])
    }
}

// MARK: - Subview

struct RadioCardImplementationView: ComponentImplementationViewable {

    // MARK: - Properties

    var configuration: Binding<RadioCardConfiguration>
    @State private var selection: Int = 0

    private let titles = ["Carte bancaire", "Virement bancaire", "Portefeuille numérique", "Paiement en 3 fois"]
    private let descriptions = [
        "Payez en toute sécurité avec votre carte de débit ou de crédit préférée.",
        "Payez par virement depuis votre compte bancaire.",
        "Payez avec votre portefeuille numérique.",
        "Payez en trois fois sans frais."
    ]
    private let icons = ["creditcard", "building.columns", "wallet.pass", "calendar"]

    // MARK: - Initialization

    init(configuration: Binding<RadioCardConfiguration>) {
        self.configuration = configuration
    }

    // MARK: - View

    var body: some View {
        SparkRadioCardGroup(selection: self.$selection) {
            ForEach(0..<self.configurationWrapped.numberOfCards, id: \.self) { index in
                self.card(at: index)
                    .disabled(self.isDisabled(at: index))
            }
        }
        .onChange(of: self.configurationWrapped.numberOfCards) { _, numberOfCards in
            // Remove the selection of the removed cards
            if self.selection >= numberOfCards {
                self.selection = 0
            }
        }
        .sparkRadioButtonIntent(self.configurationWrapped.intent)
        .sparkRadioCardOrientation(self.configurationWrapped.orientation)
        .sparkRadioCardIsRadioButtonHidden(self.configurationWrapped.isRadioButtonHidden)
        .sparkTheme(self.configurationWrapped.theme.value)
        .demoDisabled(self.configurationWrapped)
        .demoAccessibilityLabel(self.configurationWrapped)
    }

    // MARK: - Subviews

    @ViewBuilder
    private func card(at index: Int) -> some View {
        let description = self.configurationWrapped.showDescription
            ? self.descriptions[index % self.descriptions.count]
            : nil

        if self.configurationWrapped.showAddon {
            SparkRadioCard(
                tag: index,
                title: self.titles[index % self.titles.count],
                description: description
            ) {
                Image(systemName: self.icons[index % self.icons.count])
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
        } else {
            SparkRadioCard(
                tag: index,
                title: self.titles[index % self.titles.count],
                description: description
            )
        }
    }

    // MARK: - Getter

    private func isDisabled(at index: Int) -> Bool {
        self.configurationWrapped.isLastCardDisabled && index == self.configurationWrapped.numberOfCards - 1
    }
}
