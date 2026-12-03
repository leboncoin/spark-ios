//
//  TextLinkGetImageSizeUseCase.swift
//  SparkComponentTextLink
//
//  Created by robin.lemaire on 20/11/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

import SparkTheming
#if os(macOS)
import AppKit
#endif

// sourcery: AutoMockable, AutoMockTest
protocol TextLinkGetImageSizeUseCaseable {
    // sourcery: theme = "Identical"
    func execute(
        theme: any Theme,
        typography: TextLinkTypography
    ) -> TextLinkImageSize
}

struct TextLinkGetImageSizeUseCase: TextLinkGetImageSizeUseCaseable {

    // MARK: - Properties

    private let typographiesUseCase: any TextLinkGetTypographiesUseCaseable

    // MARK: - Initialization

    init(typographiesUseCase: any TextLinkGetTypographiesUseCaseable = TextLinkGetTypographiesUseCase()) {
        self.typographiesUseCase = typographiesUseCase
    }

    // MARK: - Methods

    func execute(
        theme: any Theme,
        typography: TextLinkTypography
    ) -> TextLinkImageSize {
        let typographies = self.typographiesUseCase.execute(
            theme: theme,
            typography: typography
        )

        #if os(iOS)
        let lineHeight = typographies.highlight.uiFont.lineHeight
        let pointSize = typographies.highlight.uiFont.pointSize
        #else
        let font = NSFont.systemFont(ofSize: NSFont.systemFontSize)
        let lineHeight = font.ascender - font.descender + font.leading
        let pointSize = font.pointSize
        #endif

        return .init(
            size: pointSize,
            padding: (abs(lineHeight - pointSize)) / 2
        )
    }
}
