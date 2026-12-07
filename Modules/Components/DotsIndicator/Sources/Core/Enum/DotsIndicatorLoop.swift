//
//  DotsIndicatorLoop.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The loop mode of the automatic dots indicator.
/// It sets the page requested by the indicator after the last page.
@frozen
public enum DotsIndicatorLoop: CaseIterable {
    /// The indicator stops on the last page and requests no further page.
    case stop
    /// After the last page, the indicator requests the first page and goes forward again.
    case restart
    /// After the last page, the indicator goes backward to the first page, then forward again.
    case reverse

    // MARK: - Properties

    /// The default value. Equals to **.stop**.
    public static let `default`: DotsIndicatorLoop = .stop
}
