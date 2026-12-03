//
//  RadioCardCodeSyntaxes.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

struct RadioCardCodeSyntaxes {

    static var content: [CodeSyntax] = {
        return [
            .init(title: "Basic", code: Self.basic),
            .init(title: "With description", code: Self.withDescription),
            .init(title: "With addon", code: Self.withAddon),
            .init(title: "Error intent", code: Self.errorIntent),
            .init(title: "Vertical orientation", code: Self.vertical),
            .init(title: "Without radio button", code: Self.radioButtonHidden),
            .init(title: "With a disabled card", code: Self.disabled)
        ]
    }()

    private static var basic: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire")
            SparkRadioCard(tag: 1, title: "Virement bancaire")
        }
        .sparkTheme(theme)
        """
    }

    private static var withDescription: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(
                tag: 0,
                title: "Carte bancaire",
                description: "Payez avec votre carte."
            )
            SparkRadioCard(
                tag: 1,
                title: "Virement bancaire",
                description: "Payez par virement."
            )
        }
        .sparkTheme(theme)
        """
    }

    private static var withAddon: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire") {
                Image("logo")
            }
            SparkRadioCard(tag: 1, title: "Virement bancaire")
        }
        .sparkTheme(theme)
        """
    }

    private static var errorIntent: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire")
            SparkRadioCard(tag: 1, title: "Virement bancaire")
        }
        .sparkRadioButtonIntent(.error)
        .sparkTheme(theme)
        """
    }

    private static var vertical: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire")
            SparkRadioCard(tag: 1, title: "Virement bancaire")
        }
        .sparkRadioCardOrientation(.vertical)
        .sparkTheme(theme)
        """
    }

    private static var radioButtonHidden: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire")
            SparkRadioCard(tag: 1, title: "Virement bancaire")
        }
        .sparkRadioCardIsRadioButtonHidden(true)
        .sparkTheme(theme)
        """
    }

    private static var disabled: String {
        """
        SparkRadioCardGroup(selection: $selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire")
            SparkRadioCard(tag: 1, title: "Virement bancaire")
                .disabled(true)
        }
        .sparkTheme(theme)
        """
    }
}
