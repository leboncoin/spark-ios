//
//  SnackbarShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentSnackbar

/// The Spark snackbar built from a ``SnackbarShowcaseModel``.
/// The snackbar is displayed inline (always presented) or presented from a button.
struct SnackbarShowcaseComponentView: View {

    // MARK: - Properties

    let model: SnackbarShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isPresented: Bool = false

    private var isPresentedBinding: Binding<Bool> {
        self.model.isInline ? .constant(true) : self.$isPresented
    }

    // MARK: - View

    var body: some View {
        self.snackbar()
            .sparkTheme(self.theme)
            .sparkSnackbarIntent(self.model.intent)
            .sparkSnackbarAlignment(self.model.alignment)
            .sparkSnackbarDirection(self.model.direction)
            .disabled(!self.model.isEnabled.value)
    }

    @ViewBuilder
    private func content() -> some View {
        if self.model.isInline {
            // Container of the inline snackbar
            Color.clear
                .frame(maxWidth: .infinity, minHeight: 150)
        } else {
            // Button presenting the snackbar
            Button(action: {
                self.isPresented = true
            }, label: {
                Text("Show snackbar")
            })
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity, minHeight: 250)
        }
    }

    // MARK: - Snackbar

    @ViewBuilder
    private func snackbar() -> some View {
        let icon = Image(icon: self.model.icon)

        switch (self.model.isCustomContent, self.model.title.isEmpty, self.model.isButton) {
        // Strings, with title, no button
        case (false, false, false):
            self.content()
                .sparkSnackbar(
                    icon,
                    title: self.model.title,
                    description: self.model.message,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay
                )

        // Strings, with title, with button
        case (false, false, true):
            self.content()
                .sparkSnackbar(
                    icon,
                    title: self.model.title,
                    description: self.model.message,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    button: {
                        self.button()
                    }
                )

        // Strings, without title, no button
        case (false, true, false):
            self.content()
                .sparkSnackbar(
                    icon,
                    description: self.model.message,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay
                )

        // Strings, without title, with button
        case (false, true, true):
            self.content()
                .sparkSnackbar(
                    icon,
                    description: self.model.message,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    button: {
                        self.button()
                    }
                )

        // Custom content, with title, no button
        case (true, false, false):
            self.content()
                .sparkSnackbar(
                    icon,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    titleLabel: {
                        self.customTitle()
                    },
                    descriptionLabel: {
                        self.customDescription()
                    }
                )

        // Custom content, with title, with button
        case (true, false, true):
            self.content()
                .sparkSnackbar(
                    icon,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    titleLabel: {
                        self.customTitle()
                    },
                    descriptionLabel: {
                        self.customDescription()
                    },
                    button: {
                        self.button()
                    }
                )

        // Custom content, without title, no button
        case (true, true, false):
            self.content()
                .sparkSnackbar(
                    icon,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    descriptionLabel: {
                        self.customDescription()
                    }
                )

        // Custom content, without title, with button
        case (true, true, true):
            self.content()
                .sparkSnackbar(
                    icon,
                    isPresented: self.isPresentedBinding,
                    autoDismissDelay: self.model.autoDismissDelay,
                    descriptionLabel: {
                        self.customDescription()
                    },
                    button: {
                        self.button()
                    }
                )
        }
    }

    // MARK: - Subviews

    private func button() -> some View {
        SparkButton(
            self.model.buttonTitle,
            action: {
                self.isPresented = false
            }
        )
    }

    private func customTitle() -> some View {
        HStack {
            Text(self.model.title)
            Image(systemName: "star.fill")
        }
    }

    private func customDescription() -> some View {
        HStack {
            Text(self.model.message)
            Image(systemName: "checkmark")
        }
    }
}
