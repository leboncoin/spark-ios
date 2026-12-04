//
//  SwitchImagesEither.swift
//  SparkComponentSwitch
//
//  Created by robin.lemaire on 04/07/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkCommon

#if os(iOS)
typealias SwitchImagesEither = Either<SwitchUIImages, SwitchImages>
#else
typealias SwitchImagesEither = Either<Never, SwitchImages>
#endif
