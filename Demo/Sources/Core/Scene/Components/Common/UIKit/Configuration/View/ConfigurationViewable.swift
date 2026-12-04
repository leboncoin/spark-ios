//
//  ConfigurationViewable.swift
//  SparkDemo
//
//  Created by robin.lemaire on 05/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI
import UIKit

protocol ConfigurationUIViewable<Configuration, ComponentUIView>: View {

    // MARK: - Associated Type

    associatedtype Configuration: ComponentConfiguration
    associatedtype ComponentUIView: UIView

    // MARK: - Type Alias

    typealias ComponentImplementationRepresentable = ComponentImplementationUIViewRepresentable<ComponentUIView, Configuration>

    // MARK: - Properties

    var configuration: Binding<Configuration> { get set }
    var componentImplementationViewRepresentable: ComponentImplementationRepresentable { get }

    // MARK: - Initialization

    init(
        configuration: Binding<Configuration>,
        componentImplementationViewRepresentable: ComponentImplementationRepresentable
    )
}
#endif
