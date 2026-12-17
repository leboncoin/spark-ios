//
//  SparkProgressTrackerSnapshotTests.swift
//  SparkComponentProgressTrackerSnapshotTests
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import SwiftUI
import UIKit
import SnapshotTesting
@_spi(SI_SPI) import SparkCommon
@_spi(SI_SPI) import SparkCommonSnapshotTesting
@_spi(SI_SPI) import SparkCommonTesting
@testable import SparkComponentProgressTracker
import SparkTheming
import SparkTheme

@MainActor
@Suite(.sparkConfiguration)
struct SparkProgressTrackerSnapshotTests: SwiftUIComponentSnapshotTesting {

    // MARK: - Properties

    private let theme: any Theme = SparkTheme.shared

    // MARK: - Tests

    @Test("Spark progress tracker snapshot", arguments: ProgressTrackerSnapshotScenario.allCases)
    func test(scenario: ProgressTrackerSnapshotScenario) async {
        await self.loadScenarios([scenario])
    }

    // MARK: - Scenarios

    private func loadScenarios(_ scenarios: [ProgressTrackerSnapshotScenario]) async {
        for scenario in scenarios {
            let configurations = scenario.configuration()

            for configuration in configurations {
                let view = self.component(configuration: configuration)
                    .sparkProgressTrackerIntent(configuration.intent)
                    .sparkProgressTrackerVariant(configuration.variant)
                    .sparkProgressTrackerIndicatorSize(configuration.indicatorSize)
                    .sparkProgressTrackerIsSeparatorHidden(configuration.isSeparatorHidden)
                    .disabled(!configuration.isEnabled)
                    .sparkTheme(self.theme)
                    .padding(.vertical, 8)
                    .frame(width: Self.width)
                    .background(.background)
                    .sparkIsSnapshot(true)

                let sizes = scenario.isDocumentation ? [.large] : configuration.sizes
                for size in sizes {
                    // The steps are collected after the first layout pass:
                    // the height is measured once the steps are rendered.
                    let height = await self.height(of: view, size: size)

                    await self.assertSnapshot(
                        matching: view.frame(height: height, alignment: .top),
                        named: configuration.name,
                        modes: configuration.modes,
                        sizes: [size],
                        testName: configuration.testName,
                        forDocumentation: scenario.isDocumentation
                    )
                }
            }
        }
    }

    // MARK: - Height

    private static let width: CGFloat = 375

    private func height(of view: some View, size: UIContentSizeCategory) async -> CGFloat {
        let box = HeightBox()
        let controller = UIHostingController(rootView: view
            .environment(\.sizeCategory, ContentSizeCategory(size) ?? .large)
            .fixedSize(horizontal: false, vertical: true)
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { value in
                box.value = value
            }
            .frame(maxHeight: .infinity, alignment: .top)
        )
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: Self.width, height: 3000))
        window.rootViewController = controller
        window.makeKeyAndVisible()

        for _ in 0..<5 {
            controller.view.setNeedsLayout()
            controller.view.layoutIfNeeded()
            try? await Task.sleep(for: .milliseconds(20))
        }

        window.isHidden = true
        return box.value
    }

    // MARK: - Component

    @ViewBuilder
    private func component(configuration: ProgressTrackerSnapshotConfiguration) -> some View {
        switch configuration.orientation {
        case .horizontal:
            SparkHProgressTracker(selection: .constant(configuration.selectedIndex)) {
                self.items(configuration: configuration)
            }
        case .vertical:
            SparkVProgressTracker(selection: configuration.selectedIndex) {
                self.items(configuration: configuration)
            }
        }
    }

    @ViewBuilder
    private func items(configuration: ProgressTrackerSnapshotConfiguration) -> some View {
        ForEach(0..<configuration.numberOfSteps, id: \.self) { index in
            self.item(index: index, configuration: configuration)
                .disabled(configuration.disabledIndex == index)
        }
    }

    @ViewBuilder
    private func item(index: Int, configuration: ProgressTrackerSnapshotConfiguration) -> some View {
        let indicator = configuration.indicator.content(index: index)
        let text = configuration.label.text(index: index)

        switch (configuration.indicator, configuration.label) {
        case (.custom, .none):
            SparkProgressTrackerItem(tag: index) {
                self.customIndicator()
            } label: {
                EmptyView()
            }
        case (.custom, .custom):
            SparkProgressTrackerItem(tag: index) {
                self.customIndicator()
            } label: {
                self.customLabel(index: index)
            }
        case (.custom, _):
            SparkProgressTrackerItem(tag: index, text: text ?? "") {
                self.customIndicator()
            }
        case (_, .none):
            SparkProgressTrackerItem(tag: index, indicator: indicator)
        case (_, .custom):
            SparkProgressTrackerItem(tag: index, indicator: indicator) {
                self.customLabel(index: index)
            }
        default:
            SparkProgressTrackerItem(tag: index, indicator: indicator, text: text ?? "")
        }
    }

    private func customIndicator() -> some View {
        Circle()
            .fill(.orange)
            .frame(width: 12, height: 12)
    }

    private func customLabel(index: Int) -> some View {
        VStack(spacing: 2) {
            Text("Step \(index + 1)")
            Text("Custom")
                .font(.caption)
                .foregroundStyle(.orange)
        }
    }
}

// MARK: - Extension

private extension ProgressTrackerSnapshotIndicator {

    func content(index: Int) -> ProgressTrackerIndicatorContent {
        return switch self {
        case .automatic, .custom: .automatic
        case .empty: .empty
        case .icon: .icon(Image(systemName: "star.fill"))
        case .text: .text(["A", "B", "C", "D", "E", "F"][index % 6])
        }
    }
}

private extension ProgressTrackerSnapshotLabel {

    func text(index: Int) -> String? {
        return switch self {
        case .none, .custom: nil
        case .text: "Step \(index + 1)"
        case .multiline: "Lorem ipsum dolor sit amet, consectetur adipiscing elit \(index + 1)"
        }
    }
}

// MARK: - Height Box

@MainActor
private final class HeightBox {
    var value: CGFloat = 0
}
