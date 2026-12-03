//
//  ComponentDisplayViewControllerRepresentable.swift
//  SparkDemo
//
//  Created by robin.lemaire on 05/02/2025.
//  Copyright © 2025 Leboncoin. All rights reserved.
//

#if os(iOS)
import SwiftUI
import Combine

// TODO: UIKit: iOS 17 - Modal configuration bug

// MARK: - Representable

struct ComponentDisplayViewControllerRepresentable<
    Configuration: ComponentConfiguration,
    ComponentView: UIView,
    ConfigurationView: ConfigurationUIViewable<Configuration, ComponentView>,
    ViewMaker: ComponentUIViewMaker<Configuration, ComponentView, ConfigurationView, DocumentationLinks>,
    DocumentationLinks: ComponentLinks
>: UIViewControllerRepresentable {

    // MARK: - Type Alias

    typealias UIViewControllerType = ComponentDisplayViewController<Configuration, ComponentView, ConfigurationView, ViewMaker, DocumentationLinks>

    // MARK: - Properties

    var configuration = Configuration()
    var documentationLinks = DocumentationLinks()

    // MARK: - View

    func makeUIViewController(context: Context) -> UIViewControllerType {
        .init(
            configuration: self.configuration,
            documentationLinks: self.documentationLinks
        )
    }

    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
    }
}

// MARK: - View Controller

class ComponentDisplayViewController<
    Configuration: ComponentConfiguration,
    ComponentView: UIView,
    ConfigurationView: ConfigurationUIViewable<Configuration, ComponentView>,
    ViewMaker: ComponentUIViewMaker<Configuration, ComponentView, ConfigurationView, DocumentationLinks>,
    DocumentationLinks: ComponentLinks
>: UIViewController, ComponentDisplayConfigurationControllerDelegate {

    // MARK: - Components

    private lazy var contentStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [])
        stackView.axis = .horizontal
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    // MARK: - Properties

    private var viewMaker = ViewMaker()

    private let documentationLinks: DocumentationLinks

    private var configuration: Configuration

    private var presentedComponentImpl: ComponentImplementationUIView<ComponentView, Configuration>?

    private lazy var _configuration: Binding<Configuration> = .init {
        self.configuration
    } set: { configuration in
        self.configuration = configuration
        self.reloadComponent()
    }

    private(set) lazy var componentAction: UIAction = .init { _ in
        self.showTapAlert(for: .action)
    }

    var componentTapControlSubcription: AnyCancellable?
    var componentToggleAction: UIAction = .init { _ in }

    // MARK: - Initializer

    init(
        configuration: Configuration,
        documentationLinks: DocumentationLinks
    ) {
        self.configuration = configuration
        self.documentationLinks = documentationLinks

        super.init(nibName: nil, bundle: nil)

        self.viewMaker.viewController = self

        self.setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupView() {
        // Properties
        self.view.backgroundColor = .systemGroupedBackground

        // Subviews
        self.view.addSubview(self.contentStackView)

        // Content
        self.reloadContent()

        // Add constraints
        self.setupConstraints()
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            self.contentStackView.topAnchor.constraint(equalTo: self.view.topAnchor),
            self.contentStackView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: .init(spacing: .medium)),
            self.contentStackView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -.init(spacing: .medium))
        ])
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        self.reloadNavigationItems()
    }

    // MARK: - Create

    private func createConfigurationView(afterUpdate: Bool = false) -> ConfigurationView {
        let implementationView = self.viewMaker.createComponentImplementationView(
            for: self.configuration,
            context: .configuration
        )

        if !afterUpdate {
            self.presentedComponentImpl = implementationView
        }

        let representableView: ComponentImplementationUIViewRepresentable = .init(
            configuration: self._configuration,
            componentImplementationView: implementationView
        )

        return ConfigurationView(
            configuration: self._configuration,
            componentImplementationViewRepresentable: representableView
        )
    }

    // MARK: - Reload

    private func reloadComponent() {
        // Present
        self.updatePresentRoot()
        if let presentedComponentImpl {
            self.viewMaker.updateComponentView(
                presentedComponentImpl.componentView,
                for: self.configuration
            )
        }

        // Display
        self.reloadContent()
    }

    private func reloadContent() {
        self.contentStackView.removeAllArrangedSubviews()

        let view = self.viewMaker.createComponentImplementationView(
            for: self.configuration,
            context: .display
        )
        self.contentStackView.addArrangedSubview(view)
        self.contentStackView.addArrangedSubview(UIView()) // Space
    }

    private func reloadNavigationItems() {
        self.navigationController?.topViewController?.navigationItem.rightBarButtonItems = [
            .init(
                image: .init(systemName: "pencil"),
                style: .plain,
                target: self,
                action: #selector(self.updateItemAction)
            )
        ]
    }

    // MARK: - Actions

    @objc func updateItemAction() {
        self.presentConfigurationView()
    }

    @objc func componentTouchUpInsideAction() {
        self.showTapAlert(for: .target)
    }

    func componentContentAction(name: String) -> UIAction {
        .init { _ in
            self.showTapAlert(for: .action, name: name)
        }
    }

    // MARK: - Present

    private func presentConfigurationView() {
        let hostingController = ComponentDisplayConfigurationController(rootView: self.createConfigurationView())
        hostingController.delegate = self

        self.present(hostingController, animated: true)
    }

    private func updatePresentRoot() {
        guard let hostingController = self.presentedViewController as? ComponentDisplayConfigurationController<ConfigurationView> else {
            return
        }

        hostingController.rootView = self.createConfigurationView(afterUpdate: true)
    }

    // MARK: - Alert

    func showTapAlert(for controlType: ComponentControlType, name: String? = nil) {
        let alertController = UIAlertController(
            title: .displayTapFrom(name ?? controlType.name),
            message: nil,
            preferredStyle: .alert
        )
        alertController.addAction(.init(title: .ok, style: .default))

        let parentViewController = self.presentedViewController ?? self
        parentViewController.present(alertController, animated: true)
    }

    // MARK: - ComponentDisplayConfigurationControllerDelegate

    func presentWillDisappear() {
        self.reloadContent()
    }
}
#endif
