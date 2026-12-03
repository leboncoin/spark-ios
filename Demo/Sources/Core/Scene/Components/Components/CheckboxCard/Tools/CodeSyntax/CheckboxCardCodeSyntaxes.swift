//
//  CheckboxCardCodeSyntaxes.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

struct CheckboxCardCodeSyntaxes {

    static var content: [CodeSyntax] = {
        return [
            .init(title: "Basic", code: Self.basic),
            .init(title: "With description", code: Self.withDescription),
            .init(title: "With addon", code: Self.withAddon),
            .init(title: "Error intent", code: Self.errorIntent),
            .init(title: "Vertical orientation", code: Self.vertical),
            .init(title: "Without checkbox", code: Self.checkboxHidden),
            .init(title: "With a disabled card", code: Self.disabled)
        ]
    }()

    private static var basic: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
        }
        .sparkTheme(theme)
        """
    }

    private static var withDescription: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(
                tag: 0,
                title: "Carte bancaire",
                description: "Payez avec votre carte."
            )
            SparkCheckboxCard(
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
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire") {
                Image("logo")
            }
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
        }
        .sparkTheme(theme)
        """
    }

    private static var errorIntent: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
        }
        .sparkCheckboxIntent(.error)
        .sparkTheme(theme)
        """
    }

    private static var vertical: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
        }
        .sparkCheckboxCardOrientation(.vertical)
        .sparkTheme(theme)
        """
    }

    private static var checkboxHidden: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
        }
        .sparkCheckboxCardIsCheckboxHidden(true)
        .sparkTheme(theme)
        """
    }

    private static var disabled: String {
        """
        SparkCheckboxCardGroup(selection: $selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire")
                .disabled(true)
        }
        .sparkTheme(theme)
        """
    }
}
