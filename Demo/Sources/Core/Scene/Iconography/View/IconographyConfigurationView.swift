//
//  IconographyConfigurationView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 12/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The global configuration of the icons, split in tabs (style, animation and code syntax).
/// Displayed in the inspector (right column on macOS, bottom sheet on iOS).
/// When an icon is selected, it is previewed in all the sizes.
struct IconographyConfigurationView: View {

    // MARK: - Properties

    let item: IconographyItem?
    @Binding var size: IconographySize
    @Binding var color: Color
    @Binding var backgroundColor: Color

    @State private var tab: Tab = .style
    @State private var showCopiedToast = false

    // Animation
    @State private var animationType: SparkAnimationType = .random
    @State private var isIndefinitely = false
    @State private var numberOfRepeat: Int = 1
    @State private var isPlayed = false

    // MARK: - View

    var body: some View {
        VStack(spacing: .zero) {
            DemoTabPicker(selection: self.$tab, icon: \.icon, name: \.name)
                .padding(.horizontal, Spacing.medium.rawValue)
                .padding(.top, Spacing.medium.rawValue)

            Form {
                if let item, self.tab != .code {
                    Section {
                        self.sizesView(item)
                    } footer: {
                        Text(item.name)
                            .font(.headline)
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity)
                    }
                }

                switch self.tab {
                case .style: self.styleSection
                case .animation: self.animationSection
                case .code: self.codeSection
                }
            }
            .formStyle(.grouped)

            Spacer()
        }
        .toast(String.copied, isPresented: self.$showCopiedToast)
        .onChange(of: self.item?.id) {
            self.isPlayed = false
        }
    }

    // MARK: - Style Section

    private var styleSection: some View {
        Section {
            Picker(selection: self.$size) {
                ForEach(IconographySize.allCases, id: \.rawValue) { size in
                    Text(size.name)
                        .tag(size)
                }
            } label: {
                Label(String.size, systemImage: "arrow.up.left.and.arrow.down.right")
            }

            ColorPicker(selection: self.$color) {
                Label(String.color, systemImage: "paintpalette")
            }

            ColorPicker(selection: self.$backgroundColor) {
                Label(String.backgroundColor, systemImage: "square.fill")
            }
        }
    }

    // MARK: - Animation Section

    @ViewBuilder
    private var animationSection: some View {
        Section {
            HStack {
                Picker(selection: self.$animationType) {
                    ForEach(SparkAnimationType.allCases, id: \.self) { type in
                        Text(type.name)
                            .tag(type)
                    }
                } label: {
                    Label(String.animation, systemImage: "wave.3.left.circle")
                }

                Button {
                    self.isPlayed.toggle()
                } label: {
                    Image(systemName: self.isPlayed ? "stop.fill" : "play.fill")
                        .frame(minWidth: 40)
                }
                .disabled(self.item == nil)
            }

            Toggle(isOn: self.$isIndefinitely) {
                Label(String.indefinitely, systemImage: "infinity")
            }

            if !self.isIndefinitely {
                Stepper(value: self.$numberOfRepeat, in: 1...5) {
                    Label(String.repeatCount(self.numberOfRepeat), systemImage: "repeat")
                }
            }
        } footer: {
            if self.item == nil {
                Text(String.iconographySelectIconToAnimate)
            }
        }
    }

    // MARK: - Code Section

    private var codeSection: some View {
        let contents = if let item = self.item {
            IconographyCodeSyntaxes.content(for: item)
        } else {
            IconographyCodeSyntaxes.content
        }

        return ForEach(contents, id: \.self) { content in
            Section {
                ScrollView(.horizontal) {
                    Text(CodeSyntaxStyle.apply(content.code))
                        .textSelection(.enabled)
                }
                .scrollIndicators(.hidden)
            } header: {
                HStack {
                    Text(content.title)

                    Spacer()

                    Button(String.copy, systemImage: "doc.on.doc") {
                        DemoPasteboard.copy(content.code)
                        self.showCopiedToast = true
                    }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.borderless)
                }
            }
        }
    }

    // MARK: - Sizes View

    private func sizesView(_ item: IconographyItem) -> some View {
        HStack(alignment: .bottom) {
            ForEach(IconographySize.allCases, id: \.rawValue) { size in
                VStack(spacing: Spacing.small.rawValue) {
                    item.image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: size.rawValue, height: size.rawValue)
                        .foregroundStyle(self.color)
                        .animate(
                            type: self.animationType,
                            play: self.isPlayed,
                            repeat: self.animationRepeat
                        ) {
                            self.isPlayed = false
                        }

                    Circle()
                        .fill(size == self.size ? Color.accentColor : .clear)
                        .frame(size: 8)
                }
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
                .onTapGesture {
                    self.size = size
                }
                .accessibilityLabel(size.name)
                .accessibilityAddTraits(size == self.size ? [.isButton, .isSelected] : .isButton)
            }
        }
        .padding(Spacing.medium.rawValue)
    }

    // MARK: - Getter

    private var animationRepeat: SparkAnimationRepeat {
        return if self.isIndefinitely {
            .unlimited
        } else if self.numberOfRepeat > 1 {
            .limited(self.numberOfRepeat)
        } else {
            .none
        }
    }
}

// MARK: - Tab

extension IconographyConfigurationView {

    enum Tab: String, CaseIterable, Hashable {
        case style
        case animation
        case code

        // MARK: - Properties

        var icon: String {
            return switch self {
            case .style: "paintbrush"
            case .animation: "wave.3.left.circle"
            case .code: "curlybraces"
            }
        }

        var name: String {
            return switch self {
            case .style: .tabStyle
            case .animation: .tabAnimation
            case .code: .tabCode
            }
        }
    }
}
