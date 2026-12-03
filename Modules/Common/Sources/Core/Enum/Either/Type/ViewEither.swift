//
//  ViewEither.swift
//  SparkCommonSnapshotTests
//
//  Created by michael.zimmermann on 26.10.23.
//  Copyright © 2023 Leboncoin. All rights reserved.
//

#if os(iOS)
import UIKit
#endif
import SwiftUI

#if os(iOS)
@_spi(SI_SPI) public typealias ViewEither = Either<UIView, AnyView>
#else
@_spi(SI_SPI) public typealias ViewEither = Either<Never, AnyView>
#endif
