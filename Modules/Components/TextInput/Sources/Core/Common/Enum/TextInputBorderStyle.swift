//
//  TextInputBorderStyle.swift
//  SparkComponentTextInputUnitTests
//
//  Created by Jacklyn Situmorang on 18.10.23.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit
#endif

enum TextInputBorderStyle: CaseIterable {
    case roundedRect
    case none

    // MARK: - Properties

    static var `default` = Self.roundedRect

    // MARK: - Initialization

    #if os(iOS)
    init(_ borderStyle: UITextField.BorderStyle) {
        switch borderStyle {
        case .roundedRect:
            self = .roundedRect
        default:
            self = .none
        }
    }
    #endif
}

#if os(iOS)
extension UITextField.BorderStyle {

    // MARK: - Initialization

    init(_ borderStyle: TextInputBorderStyle) {
        switch borderStyle {
        case .roundedRect:
            self = .roundedRect
        case .none:
            self = .none
        }
    }
}
#endif
