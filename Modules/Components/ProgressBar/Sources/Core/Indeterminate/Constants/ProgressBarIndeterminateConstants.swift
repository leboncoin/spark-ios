//
//  ProgressBarIndeterminateConstants.swift
//  SparkComponentProgressBar
//
//  Created by robin.lemaire on 20/09/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import Foundation

/// Used only by the UIKit views. The SwiftUI views use the ``ProgressBarToken``.
enum ProgressBarIndeterminateConstants {
    enum Animation {
        /// Animation duration is 400ms
        static let duration = ProgressBarToken.Animation().duration
        /// Animation max width ratio is 0.5 (component half the width)
        static let maxWidthRatio = ProgressBarToken.Size().indeterminateIndicatorMaxWidthRatio
    }
}
