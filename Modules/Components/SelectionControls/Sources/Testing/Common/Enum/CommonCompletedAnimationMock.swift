//
//  CommonCompletedAnimationMock.swift
//  SparkComponentSelectionControls
//
//  Created by robin.lemaire on 08/09/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
@testable import SparkComponentSelectionControls

@_spi(SI_SPI) public enum CommonCompletedAnimationMock: CommonCompletedAnimation {
    case one
    case two
}
#endif
