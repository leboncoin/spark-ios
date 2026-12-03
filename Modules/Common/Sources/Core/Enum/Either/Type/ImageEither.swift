//
//  Either+ImageEquatable.swift
//  SparkCommon
//
//  Created by robin.lemaire on 04/07/2023.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit
#endif
import SwiftUI

#if os(iOS)
@_spi(SI_SPI) public typealias ImageEither = Either<UIImage, Image>
#else
@_spi(SI_SPI) public typealias ImageEither = Either<Never, Image>
#endif
