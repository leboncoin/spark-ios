//
//  DemoTabPicker.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// Full width segmented control with icons (the native segmented picker doesn't stretch on macOS).
struct DemoTabPicker<Tab>: View where Tab: CaseIterable & Hashable, Tab.AllCases: RandomAccessCollection {

    // MARK: - Properties

    @Binding var selection: Tab
    var tabs: [Tab] = Array(Tab.allCases)
    let icon: (Tab) -> String
    var name: (Tab) -> String = { $0.name }

    // MARK: - View

    var body: some View {
        HStack(spacing: 2) {
            ForEach(self.tabs, id: \.self) { tab in
                let isSelected = tab == self.selection

                Button {
                    self.selection = tab
                } label: {
                    Image(systemName: self.icon(tab))
                        .frame(height: 20)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, Padding.small.rawValue)
                        .background {
                            Capsule()
                                .fill(isSelected ? Color.secondary.opacity(0.35) : .clear)
                        }
                        .contentShape(Rectangle())
                        .padding(Padding.xxSmall.rawValue)
                }
                .buttonStyle(.plain)
                .help(self.name(tab))
                .accessibilityLabel(self.name(tab))
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
            }
        }
        .background {
            Capsule()
                .fill(Color.secondary.opacity(0.15))
        }
    }
}
