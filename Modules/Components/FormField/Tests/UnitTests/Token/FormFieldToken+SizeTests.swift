//
//  FormFieldToken+SizeTests.swift
//  SparkComponentFormFieldUnitTests
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Testing
import Foundation
@testable import SparkComponentFormField
@_spi(SI_SPI) import SparkTheming
@_spi(SI_SPI) import SparkThemingTesting

struct FormFieldTokenSizeTests {

    // MARK: - Tests

    @Test("Icon should return 18")
    func iconShouldReturn18() {
        #expect(FormFieldToken.Size().icon == 18)
    }
}
