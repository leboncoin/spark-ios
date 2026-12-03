//
//  UITraitCollection+ExtensionTests.swift
//  SparkSnapshotTesting
//
//  Created by robin.lemaire on 05/05/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit

@_spi(SI_SPI) public extension UITraitCollection {

    // MARK: - Properties

    static let darkMode: UITraitCollection = .init(
        traitsFrom: [
            .init(userInterfaceStyle: .dark)
        ]
    )
}
#endif
