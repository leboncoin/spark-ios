//
//  TypographyItemViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct TypographyItemViewModel: Hashable {

    // MARK: - Properties

    let name: String
    let description: String
    let font: Font
    let size: String
    let weight: String
    let style: String

    // MARK: - Initialization

    init(name: String,
         token: any TypographyFontToken) {
        self.name = name
        #if os(iOS)
        self.description = token.uiFont.fontName + "\(Int(token.uiFont.pointSize))"
        #else
        self.description = ""
        #endif
        self.font = token.font

        // The values are private in the token, read them with a mirror.
        let children = Mirror(reflecting: token).children
        func value(_ label: String) -> Any? {
            children.first { $0.label == label }?.value
        }

        self.size = (value("fontSize") as? CGFloat).map { "\(Int($0))" } ?? "-"
        self.weight = (value("weight") as? TypographyFontWeight).map { "\($0)" } ?? "-"
        self.style = (value("fontTextStyle") as? TypographyFontStyle).map { "\($0)" } ?? "-"
    }
}
