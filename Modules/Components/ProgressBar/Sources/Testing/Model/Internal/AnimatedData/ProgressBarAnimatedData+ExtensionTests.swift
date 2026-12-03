//
//  ProgressBarIndeterminateAnimatedData+ExtensionTests.swift
//  SparkComponentProgressBarTests
//
//  Created by robin.lemaire on 29/09/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

#if os(iOS)
@testable import SparkComponentProgressBar
import Foundation

extension ProgressBarIndeterminateAnimatedData {

    // MARK: - Properties

    static func mocked(
        leadingSpaceWidth: CGFloat = 1,
        indicatorWidth: CGFloat = 2
    ) -> Self {
        return .init(
            leadingSpaceWidth: leadingSpaceWidth,
            indicatorWidth: indicatorWidth
        )
    }
}
#endif
