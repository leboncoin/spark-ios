//
//  BorderItemViewModel.swift
//  SparkDemo
//
//  Created by robin.lemaire on 01/03/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI

struct BorderItemViewModel: ThemeTokenItem {

    // MARK: - Properties

    let id: String
    let name: String
    let contentHeight: CGFloat
    let width: CGFloat
    let radius: CGFloat
    let isHighlighted: Bool
    let detail: ThemeTokenDetail

    // MARK: - Initialization

    init(widthName: String,
         width: CGFloat,
         radiusName: String,
         radius: CGFloat,
         isHighlighted: Bool = false) {
        self.id = "\(widthName)-\(radiusName)-\(isHighlighted)"
        self.name = isHighlighted ? "\(widthName) width" : "\(radiusName) radius"
        self.contentHeight = radius.isFinite && !radius.isZero ? radius * 4 : 50
        self.width = width
        self.radius = radius
        self.isHighlighted = isHighlighted

        let radiusValue = radius.isFinite ? "\(Int(radius))px" : "half"

        self.detail = .init(
            title: "\(widthName) width - \(radiusName) radius",
            infos: [
                .init(label: .themeWidth, icon: "line.horizontal.3", value: "\(Int(width))px"),
                .init(label: .themeRadius, icon: "square.dashed", value: radiusValue),
                .init(label: .themeHighlighted, icon: "highlighter", value: isHighlighted ? .yes : .no)
            ],
            codeSyntaxes: [
                .init(
                    title: "SwiftUI",
                    code: Self.code(
                        method: "sparkBorder",
                        width: width,
                        widthName: widthName,
                        radius: radius,
                        radiusName: radiusName,
                        canOmitRadius: true,
                        isHighlighted: isHighlighted
                    )
                ),
                .init(
                    title: "UIKit",
                    code: Self.code(
                        method: "sparkBorderRadius",
                        width: width,
                        widthName: widthName,
                        radius: radius,
                        radiusName: radiusName,
                        canOmitRadius: false,
                        isHighlighted: isHighlighted
                    )
                )
            ]
        )
    }

    // MARK: - Methods

    /// - Without border width, only the corner radius is applied (same API for SwiftUI and UIKit).
    /// - Without radius, only the border is applied if the API allows it (*canOmitRadius*, SwiftUI only).
    private static func code(
        method: String,
        width: CGFloat,
        widthName: String,
        radius: CGFloat,
        radiusName: String,
        canOmitRadius: Bool,
        isHighlighted: Bool
    ) -> String {
        let highlighted = isHighlighted ? ",\n    isHighlighted: true" : ""

        if width.isZero {
            return """
            view.sparkCornerRadius(
                theme.border.radius.\(radiusName)\(highlighted)
            )
            """
        }

        if canOmitRadius, radius.isZero, !isHighlighted {
            return """
            view.\(method)(
                width: theme.border.width.\(widthName),
                colorToken: theme.colors.base.outline
            )
            """
        }

        return """
        view.\(method)(
            width: theme.border.width.\(widthName),
            radius: theme.border.radius.\(radiusName)\(highlighted),
            colorToken: theme.colors.base.outline
        )
        """
    }
}
