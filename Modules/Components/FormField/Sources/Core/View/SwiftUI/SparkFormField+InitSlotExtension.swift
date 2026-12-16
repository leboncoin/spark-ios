//
//  SparkFormField+InitSlotExtension.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

// swiftlint:disable file_length

/// The slot (custom views) inits of the ``SparkFormField``.
public extension SparkFormField {

    // MARK: - Content only

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: EmptyView(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Helper == EmptyView {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: EmptyView(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: helper(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Helper + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Description == EmptyView {
        self.init(
            title: EmptyView(),
            description: EmptyView(),
            helper: helper(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - description: The description displayed between the title and the content.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder description: () -> Description,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: description(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - description: The description displayed between the title and the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder description: () -> Description,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Helper == EmptyView {
        self.init(
            title: EmptyView(),
            description: description(),
            helper: EmptyView(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description + Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder description: () -> Description,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView, Counter == EmptyView {
        self.init(
            title: EmptyView(),
            description: description(),
            helper: helper(),
            counter: EmptyView(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Description + Helper + Counter

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder description: () -> Description,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Title == EmptyView {
        self.init(
            title: EmptyView(),
            description: description(),
            helper: helper(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder content: () -> Content
    ) where Description == EmptyView, Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: title(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Description == EmptyView, Helper == EmptyView {
        self.init(
            title: title(),
            description: EmptyView(),
            helper: EmptyView(),
            counter: counter(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder content: () -> Content
    ) where Description == EmptyView, Counter == EmptyView {
        self.init(
            title: title(),
            description: EmptyView(),
            helper: helper(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Description == EmptyView {
        self.init(
            title: title(),
            description: EmptyView(),
            helper: helper(),
            counter: counter(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder description: () -> Description,
        @ViewBuilder content: () -> Content
    ) where Helper == EmptyView, Counter == EmptyView {
        self.init(
            title: title(),
            description: description(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder description: () -> Description,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) where Helper == EmptyView {
        self.init(
            title: title(),
            description: description(),
            helper: EmptyView(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }

    // MARK: - Title + Description + Helper

    /// Create a form field around a content.
    ///
    /// - Parameters:
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder description: () -> Description,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder content: () -> Content
    ) where Counter == EmptyView {
        self.init(
            title: title(),
            description: description(),
            helper: helper(),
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
    ///   - clearAction: The action of the clear button. If nil, the clear button is not displayed.
    ///   - title: The title displayed above the content.
    ///   - description: The description displayed between the title and the content.
    ///   - helper: The helper displayed below the content.
    ///   Its icon depends on the ``sparkFormFieldState(_:)``.
    ///   - counter: The counter displayed at the bottom trailing of the content.
    ///   **Must be** a ``SparkFormFieldCounter`` (other views are not supported by the design system).
    ///   - content: The content (input, text area, checkbox, ...) wrapped by the form field.
    init(
        clearAction: (@MainActor () -> Void)? = nil,
        @ViewBuilder title: () -> Title,
        @ViewBuilder description: () -> Description,
        @ViewBuilder helper: () -> Helper,
        @ViewBuilder counter: () -> Counter,
        @ViewBuilder content: () -> Content
    ) {
        self.init(
            title: title(),
            description: description(),
            helper: helper(),
            counter: counter(),
            clearAction: clearAction,
            content: content()
        )
    }
}
