//
//  CGFloat+DotsIndicatorExtension.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import CoreGraphics

extension CGFloat {

    // MARK: - Methods

    /// Returns the position (*self*) wrapped between **0** and *numberOfPages* (floor modulo).
    /// A position which is not finite returns **0**.
    func wrappedDotsIndicatorPosition(numberOfPages: Int) -> CGFloat {
        guard numberOfPages > 0, self.isFinite else {
            return 0
        }

        let count = CGFloat(numberOfPages)
        let remainder = self.truncatingRemainder(dividingBy: count)
        return remainder < 0 ? remainder + count : remainder
    }

    /// Returns the page of the position (*self*): the nearest page, wrapped between the first and the last page.
    func dotsIndicatorPage(numberOfPages: Int) -> Int {
        guard numberOfPages > 0 else {
            return 0
        }

        let page = Int(self.wrappedDotsIndicatorPosition(numberOfPages: numberOfPages).rounded())
        return page == numberOfPages ? 0 : page
    }

    /// Returns how close the dot at *index* is to the active state for the position (*self*),
    /// from **0** (inactive) to **1** (active).
    ///
    /// The integer part of the position is the page, the fraction is the progress toward the next page.
    /// The distance is circular: with 5 pages,
    /// the position 4.7 gives a progress of 0.3 to the dot 4 and 0.7 to the dot 0.
    ///
    /// Returns **1** when there is one page or less.
    func dotsIndicatorProgress(index: Int, numberOfPages: Int) -> CGFloat {
        guard numberOfPages > 1 else {
            return 1
        }

        let count = CGFloat(numberOfPages)
        let position = self.wrappedDotsIndicatorPosition(numberOfPages: numberOfPages)
        let distance = Swift.abs(position - CGFloat(index))
        return Swift.min(Swift.max(1 - Swift.min(distance, count - distance), 0), 1)
    }
}
