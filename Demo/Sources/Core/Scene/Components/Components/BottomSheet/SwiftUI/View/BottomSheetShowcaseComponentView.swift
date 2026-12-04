//
//  BottomSheetShowcaseComponentView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
import SparkComponentBottomSheet

/// The button presenting the Spark bottom sheet built from a ``BottomSheetShowcaseModel``.
struct BottomSheetShowcaseComponentView: View {

    // MARK: - Properties

    let model: BottomSheetShowcaseModel
    private let theme = DemoThemes.shared.mainTheme.value

    @State private var isPresented: Bool = false
    @State private var height: CGFloat = 100

    // MARK: - View

    var body: some View {
        Button("Show bottom sheet") {
            self.isPresented = true
        }
        .buttonStyle(.borderedProminent)
        .sheet(isPresented: self.$isPresented) {
            self.sheetContent()
        }
        .sparkTheme(self.theme)
    }

    // MARK: - Sheet

    @ViewBuilder
    private func sheetContent() -> some View {
        if self.model.contentType.isScrollView {
            // Scrollable content, medium and max height detents
            ScrollView {
                self.presentedView()
            }
            .scrollIndicators(.visible)
            .presentationDetents([.medium, .maxHeight])
        } else {
            // Content height and other detent
            self.presentedView()
                .readHeight(self.$height)
                .presentationDetents([.height(self.height), self.model.contentType.otherDetent])
        }
    }

    private func presentedView() -> some View {
        VStack(spacing: .xLarge) {
            Text("Bottom Sheet")
                .font(.title)

            Text(self.model.contentType.text)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding()

            Button("Dismiss") {
                self.isPresented = false
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(.top, .large)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
