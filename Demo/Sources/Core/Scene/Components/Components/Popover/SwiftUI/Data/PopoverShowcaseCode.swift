//
//  PopoverShowcaseCode.swift
//  SparkDemo
//
//  Created by robin.lemaire on 27/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentPopover

/// Build the code to implement a popover from a model.
enum PopoverShowcaseCode: ComponentShowcaseCodeBuilder {

    // MARK: - Modifier

    enum Modifier: ComponentShowcaseCodeModifier {

        // MARK: - Methods

        func code(_ model: PopoverShowcaseModel) -> String {
            return ""
        }
    }

    // MARK: - Methods

    static func code(
        _ model: PopoverShowcaseModel,
        modifiers: [Modifier] = []
    ) -> String {
        var code = "MyButton(isPresented: $isPresented)\n"
        code += "    .popover(\n"
        code += "        theme: theme,\n"
        code += "        intent: .\(model.intent),\n"
        code += "        isPresented: $isPresented"
        if model.arrowEdge != .top {
            code += ",\n        arrowEdge: .\(model.arrowEdge)"
        }
        code += "\n    ) { colors in\n"
        code += "        Text(\"\(model.text)\")\n"
        code += "            .foregroundStyle(colors.foreground.color)\n"
        code += "    }"

        for modifier in modifiers {
            code += "\n" + modifier.code(model)
        }

        return code
    }
}
