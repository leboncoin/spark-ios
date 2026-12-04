//
//  View+AppUpdateAlertExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(macOS)
import SwiftUI

extension View {

    /// Checks on launch if a newer Spark version exists and displays an alert
    /// with a link to download the latest macOS demo app.
    func appUpdateAlert() -> some View {
        self.modifier(AppUpdateAlertViewModifier())
    }
}

// MARK: - ViewModifier

private struct AppUpdateAlertViewModifier: ViewModifier {

    // MARK: - Properties

    @State private var update: DemoAppUpdateChecker.Update?
    @Environment(\.openURL) private var openURL

    // MARK: - View

    func body(content: Content) -> some View {
        content
            .task {
                self.update = await DemoAppUpdateChecker().check()
            }
            .alert(
                String.appUpdateTitle,
                isPresented: Binding(
                    get: { self.update != nil },
                    set: { if !$0 { self.update = nil } }
                ),
                presenting: self.update
            ) { update in
                Button(String.appUpdateDownload) {
                    self.openURL(update.downloadURL)
                }
                Button(String.appUpdateLater, role: .cancel) { }
            } message: { update in
                Text(String.appUpdateMessage(current: update.currentVersion, latest: update.latestVersion))
            }
    }
}
#endif
