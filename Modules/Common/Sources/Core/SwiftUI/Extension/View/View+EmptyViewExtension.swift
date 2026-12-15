//
//  View+EmptyViewExtension.swift
//  SparkCommon
//
//  Created by robin.lemaire on 11/02/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

public extension View {

    /// Get if the view is an EmptyView or a nil optional view.
    ///
    /// A nil optional view is built by a *ViewBuilder* with a condition
    /// without *else* (e.g. `if let title { Text(title) }` when title is nil).
    ///
    /// - Note: An `if/else` condition with an `EmptyView` in one of the branches
    /// is not detected (the SwiftUI conditional content can't be inspected).
    var isEmptyView: Bool {
        if self is EmptyView {
            return true
        }

        return (self as? OptionalViewProtocol)?.isNil ?? false
    }
}

// MARK: - Optional

private protocol OptionalViewProtocol {
    var isNil: Bool { get }
}

extension Optional: OptionalViewProtocol where Wrapped: View {

    // MARK: - Properties

    fileprivate var isNil: Bool {
        return self == nil
    }
}
