//
//  ComponentShowcaseCodeView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The highlighted code of a property, with a copy button.
struct ComponentShowcaseCodeView: View {

    // MARK: - Properties

    let code: String
    @State private var showCopiedToast = false

    // MARK: - View

    var body: some View {
        VStack(alignment: .trailing, spacing: .small) {
            Button(String.copy, systemImage: "doc.on.doc") {
                DemoPasteboard.copy(self.code)
                self.showCopiedToast = true
            }
            .labelStyle(.iconOnly)
            .buttonStyle(.borderless)

            ScrollView(.horizontal) {
                Text(CodeSyntaxStyle.apply(self.code))
                    .font(.system(.footnote, design: .monospaced))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .scrollIndicators(.hidden)
        }
        .padding(.all, .medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color.demoGroupedBackground)
        .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))
        .toast(.copied, isPresented: self.$showCopiedToast)
    }
}
