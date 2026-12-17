//
//  ProgressTrackerToken+Colors.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ProgressTrackerToken {

    /// Contains the color token values of the ProgressTracker.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The color of the track (the separator between the indicators).
        public var track: any ColorToken {
            return self.theme.colors.base.outline
        }

        // MARK: - Methods

        /// The background color of the indicator.
        public func indicatorBackground(
            intent: ProgressTrackerIntent,
            variant: ProgressTrackerVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            if isSelected {
                return self.mainColor(intent: intent)
            } else if isPressed {
                return self.containerPressedColor(intent: intent)
            }

            return switch variant {
            case .tinted: self.containerColor(intent: intent)
            case .outlined: ColorTokenDefault.clear
            }
        }

        /// The border color of the indicator.
        ///
        /// The border is always displayed:
        /// with the **tinted** variant, it uses the same color as the background.
        public func indicatorBorder(
            intent: ProgressTrackerIntent,
            variant: ProgressTrackerVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            return switch variant {
            case .tinted:
                self.indicatorBackground(
                    intent: intent,
                    variant: variant,
                    isSelected: isSelected,
                    isPressed: isPressed
                )
            case .outlined:
                self.mainColor(intent: intent)
            }
        }

        /// The content (text and icon) color of the indicator.
        public func indicatorContent(
            intent: ProgressTrackerIntent,
            variant: ProgressTrackerVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            guard !isSelected else {
                return self.onMainColor(intent: intent)
            }

            return switch variant {
            case .tinted: self.onContainerColor(intent: intent)
            case .outlined: self.mainColor(intent: intent)
            }
        }

        /// The color of the label.
        public func label(isEnabled: Bool, isUpcoming: Bool) -> any ColorToken {
            let onSurface = self.theme.colors.base.onSurface

            if !isEnabled {
                return onSurface.opacity(self.theme.dims.dim3)
            } else if isUpcoming {
                return onSurface.opacity(self.theme.dims.dim1)
            } else {
                return onSurface
            }
        }

        // MARK: - Private Methods

        private func mainColor(intent: ProgressTrackerIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.neutral
            case .success: colors.feedback.success
            default: colors.support.support
            }
        }

        private func onMainColor(intent: ProgressTrackerIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.onNeutral
            case .success: colors.feedback.onSuccess
            default: colors.support.onSupport
            }
        }

        private func containerColor(intent: ProgressTrackerIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.neutralContainer
            case .success: colors.feedback.successContainer
            default: colors.support.supportContainer
            }
        }

        private func onContainerColor(intent: ProgressTrackerIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.onNeutralContainer
            case .success: colors.feedback.onSuccessContainer
            default: colors.support.onSupportContainer
            }
        }

        private func containerPressedColor(intent: ProgressTrackerIntent) -> any ColorToken {
            let states = self.theme.colors.states

            return switch intent {
            case .neutral: states.neutralContainerPressed
            case .success: states.successContainerPressed
            default: states.supportContainerPressed
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
