//
//  ChipToken+Colors.swift
//  SparkComponentChip
//
//  Created by robin.lemaire on 27/10/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Colors

public extension ChipToken {

    /// Contains the color token values of the Chip.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        // MARK: - Methods

        /// The background color of the chip.
        ///
        /// All variants share the same colors, except for the selected state
        /// where the tinted variant differs from the outlined and dashed variants.
        public func background(
            intent: ChipIntent,
            variant: ChipVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            guard !isPressed else {
                return self.pressedColor(intent: intent)
            }

            guard isSelected else {
                return intent == .surface ? self.theme.colors.base.surface : ColorTokenDefault.clear
            }

            return switch variant {
            case .tinted:
                self.tintedSelectedColor(intent: intent)
            case .outlined, .dashed:
                intent == .surface ? self.theme.colors.states.surfacePressed : self.containerColor(intent: intent)
            }
        }

        /// The border color of the chip.
        public func border(
            intent: ChipIntent,
            variant: ChipVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            guard isSelected, !isPressed else {
                return self.theme.colors.base.outline
            }

            return switch variant {
            case .tinted:
                ColorTokenDefault.clear
            case .outlined, .dashed:
                intent == .surface ? self.theme.colors.base.outlineHigh : self.mainColor(intent: intent)
            }
        }

        /// The content (title and icon) color of the chip.
        public func content(
            intent: ChipIntent,
            variant: ChipVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            guard isSelected, !isPressed else {
                return self.onContainerColor(intent: intent)
            }

            return switch variant {
            case .tinted:
                self.onTintedSelectedColor(intent: intent)
            case .outlined, .dashed:
                self.mainColor(intent: intent)
            }
        }

        /// The color of the extra content (e.g. the clear icon) of the chip.
        public func extraContent(
            intent: ChipIntent,
            variant: ChipVariant,
            isSelected: Bool,
            isPressed: Bool
        ) -> any ColorToken {
            guard isSelected, !isPressed, variant == .tinted else {
                return self.theme.colors.feedback.neutral
            }

            return self.onTintedSelectedColor(intent: intent)
        }

        // MARK: - Private Methods

        private func pressedColor(intent: ChipIntent) -> any ColorToken {
            return switch intent {
            case .surface:
                self.theme.colors.states.surfacePressed
            default:
                self.mainColor(intent: intent).opacity(self.theme.dims.dim5)
            }
        }

        private func tintedSelectedColor(intent: ChipIntent) -> any ColorToken {
            return switch intent {
            case .surface:
                self.theme.colors.base.surfaceInverse
            default:
                self.mainColor(intent: intent)
            }
        }

        private func onTintedSelectedColor(intent: ChipIntent) -> any ColorToken {
            return switch intent {
            case .surface:
                self.theme.colors.base.onSurfaceInverse
            default:
                self.onMainColor(intent: intent)
            }
        }

        private func mainColor(intent: ChipIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.neutral
            case .surface: colors.base.onSurface
            default: colors.support.support
            }
        }

        private func onMainColor(intent: ChipIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.onNeutral
            case .surface: colors.base.onSurface
            default: colors.support.onSupport
            }
        }

        private func containerColor(intent: ChipIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.neutralContainer
            case .surface: colors.base.surface
            default: colors.support.supportContainer
            }
        }

        private func onContainerColor(intent: ChipIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .neutral: colors.feedback.onNeutralContainer
            case .surface: colors.base.onSurface
            default: colors.support.onSupportContainer
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
