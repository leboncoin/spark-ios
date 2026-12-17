//
//  AppearanceOverridesView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Host a SwiftUI content with an overridden appearance (light / dark) and contrast.
/// The SwiftUI environment can't override the contrast, so the content is hosted
/// in a UIKit controller (iOS) or an AppKit view (macOS) with the overridden traits.
struct AppearanceOverridesView<Content: View> {

    // MARK: - Properties

    let isDark: Bool
    let isHighContrast: Bool
    let content: () -> Content

    // MARK: - Getter

    fileprivate func rootView() -> AnyView {
        AnyView(
            self.content()
                .padding(.all, .large)
                .frame(minHeight: 100)
        )
    }
}

#if os(iOS)

// MARK: - iOS

extension AppearanceOverridesView: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> UIHostingController<AnyView> {
        let controller = UIHostingController(rootView: self.rootView())
        // The content size can change after the first layout (e.g. a component collecting its items
        // through preferences): the intrinsic content size is invalidated so SwiftUI measures it again.
        controller.sizingOptions = .intrinsicContentSize
        controller.view.backgroundColor = .secondarySystemGroupedBackground
        self.updateTraits(controller)
        return controller
    }

    func updateUIViewController(_ controller: UIHostingController<AnyView>, context: Context) {
        controller.rootView = self.rootView()
        self.updateTraits(controller)
    }

    func sizeThatFits(
        _ proposal: ProposedViewSize,
        uiViewController controller: UIHostingController<AnyView>,
        context: Context
    ) -> CGSize? {
        let size = controller.sizeThatFits(in: CGSize(
            width: proposal.width ?? UIView.layoutFittingExpandedSize.width,
            height: UIView.layoutFittingExpandedSize.height
        ))

        return CGSize(width: proposal.width ?? size.width, height: size.height)
    }

    // MARK: - Private Methods

    private func updateTraits(_ controller: UIViewController) {
        controller.traitOverrides.userInterfaceStyle = self.isDark ? .dark : .light
        controller.traitOverrides.accessibilityContrast = self.isHighContrast ? .high : .normal
    }
}

#else

// MARK: - macOS

extension AppearanceOverridesView: NSViewRepresentable {

    func makeNSView(context: Context) -> NSHostingView<AnyView> {
        let view = NSHostingView(rootView: self.rootView())
        view.wantsLayer = true
        self.updateAppearance(view)
        return view
    }

    func updateNSView(_ view: NSHostingView<AnyView>, context: Context) {
        view.rootView = self.rootView()
        self.updateAppearance(view)
    }

    func sizeThatFits(
        _ proposal: ProposedViewSize,
        nsView view: NSHostingView<AnyView>,
        context: Context
    ) -> CGSize? {
        let size = view.fittingSize
        return CGSize(width: proposal.width ?? size.width, height: size.height)
    }

    // MARK: - Private Methods

    private func updateAppearance(_ view: NSView) {
        let name: NSAppearance.Name = switch (self.isDark, self.isHighContrast) {
        case (false, false): .aqua
        case (true, false): .darkAqua
        case (false, true): .accessibilityHighContrastAqua
        case (true, true): .accessibilityHighContrastDarkAqua
        }

        view.appearance = NSAppearance(named: name)
        view.layer?.backgroundColor = view.appearance.map { appearance in
            var color = NSColor.controlBackgroundColor.cgColor
            appearance.performAsCurrentDrawingAppearance {
                color = NSColor.controlBackgroundColor.cgColor
            }
            return color
        }
    }
}

#endif
