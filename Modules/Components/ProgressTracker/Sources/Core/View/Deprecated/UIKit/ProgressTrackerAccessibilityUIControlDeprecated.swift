//
//  ProgressTrackerAccessibilityUIControlDeprecated.swift
//  Spark
//
//  Created by Michael Zimmermann on 15.04.24.
//  Copyright © 2024 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit

final class ProgressTrackerAccessibilityUIControlDeprecated: UIControl {

    override var isHighlighted: Bool {
        didSet {
            self.subviews
                .compactMap{$0 as? UIControl}
                .forEach { $0.isHighlighted = self.isHighlighted }
        }
    }
}
#endif
