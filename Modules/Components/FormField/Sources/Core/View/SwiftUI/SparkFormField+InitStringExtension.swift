//
//  SparkFormField+InitStringExtension.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

// swiftlint:disable file_length

/// The String inits of the ``SparkFormField``.
public extension SparkFormField {

    // MARK: - Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Helper == EmptyView, Counter == SparkFormFieldCounter {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: EmptyView(),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        helper: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Helper == Text, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: Text(helper),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Helper + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        helper: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Helper == Text, Counter == SparkFormFieldCounter {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: Text(helper),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - description: The description displayed between the title and the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        description: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == Text, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: Text(description),
            helper: EmptyView(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - description: The description displayed between the title and the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        description: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == Text, Helper == EmptyView, Counter == SparkFormFieldCounter {
        self.init(
            title: EmptyView(),
            description: Text(description),
            helper: EmptyView(),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description + Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        description: String,
        helper: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == Text, Helper == Text, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: Text(description),
            helper: Text(helper),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description + Helper + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        description: String,
        helper: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == Text, Helper == Text, Counter == SparkFormFieldCounter {
        self.init(
            title: EmptyView(),
            description: Text(description),
            helper: Text(helper),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == EmptyView, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: Text(title),
            description: EmptyView(),
            helper: EmptyView(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == EmptyView, Helper == EmptyView, Counter == SparkFormFieldCounter {
        self.init(
            title: Text(title),
            description: EmptyView(),
            helper: EmptyView(),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Helper

    /// Create a form field around a content.
    ///
    /// ![Title and helper.](component_helper.png)
    /// ![With a clear button.](component_clear_button.png)
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        helper: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == EmptyView, Helper == Text, Counter == EmptyView {
        self.init(
            title: Text(title),
            description: EmptyView(),
            helper: Text(helper),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Helper + Counter

    /// Create a form field around a content.
    ///
    /// ![Title, helper and counter.](component_counter.png)
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        helper: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == EmptyView, Helper == Text, Counter == SparkFormFieldCounter {
        self.init(
            title: Text(title),
            description: EmptyView(),
            helper: Text(helper),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Description

    /// Create a form field around a content.
    ///
    /// ![Title and description.](component.png)
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        description: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == Text, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: Text(title),
            description: Text(description),
            helper: EmptyView(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Description + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        description: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == Text, Helper == EmptyView, Counter == SparkFormFieldCounter {
        self.init(
            title: Text(title),
            description: Text(description),
            helper: EmptyView(),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Description + Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        description: String,
        helper: String,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == Text, Helper == Text, Counter == EmptyView {
        self.init(
            title: Text(title),
            description: Text(description),
            helper: Text(helper),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Description + Helper + Counter

    /// Create a form field around a content.
    ///
    /// ![All the addons.](component_full.png)
    ///
    /// - Parameters:
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        title: String,
        description: String,
        helper: String,
        counter: SparkFormFieldCounter,
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == Text, Description == Text, Helper == Text, Counter == SparkFormFieldCounter {
        self.init(
            title: Text(title),
            description: Text(description),
            helper: Text(helper),
            counter: counter,
            clearAction: clearAction,
            content: content()
        )
    }
}
