//
//  TextLinkGetImageSizeUseCaseDeprecated.swift
//  SparkComponentTextLink
//
//  Created by robin.lemaire on 14/12/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SparkTheming
#if os(macOS)
import AppKit
#endif

// sourcery: AutoMockable, AutoMockTest
@available(*, deprecated, message: "Not used by the new SparkTextLink or SparkUITextLink")
protocol TextLinkGetImageSizeUseCaseDeprecatedable {
    func execute(typographies: TextLinkTypographies) -> TextLinkImageSize
}

struct TextLinkGetImageSizeUseCaseDeprecated: TextLinkGetImageSizeUseCaseDeprecatedable {

    // MARK: - Methods

    func execute(
        typographies: TextLinkTypographies
    ) -> TextLinkImageSize {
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
