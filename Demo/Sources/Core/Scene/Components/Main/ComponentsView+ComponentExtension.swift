//
//  ComponentsView+ComponentExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 19/01/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension ComponentsView {

    enum Component: String, CaseIterable, Hashable {
        case adaptativeStack
        case avatar
        case awarenessCard
        case badge
        case bottomSheet
        case button
        case card
        case checkbox
        case checkboxCard
        case checkboxGroup
        case chip
        case circularMeter
        case divider
        case dotsIndicator
        case fileUpload
        case formField
        case icon
        case inputOTP
        case popover
        case progressBar
        case progressBarIndeterminate
        case progressTracker
        case progressTrackerHorizontal
        case progressTrackerVertical
        case radioButton
        case radioCard
        case radioGroup
        case ratingDisplay
        case ratingInput
        case segmentedControl
        case segmentedGauge
        case slider
        case snackbar
        case spinner
        case stepper
        case tab
        case tag
        case textEditor
        case textField
        case textFieldAddons
        case textLink
        case toggle

        // MARK: - Properties

        var familly: Familly {
            switch self {
            case .adaptativeStack: .style
            case .avatar: .visualAsset
            case .awarenessCard: .layout
            case .badge: .indicator
            case .bottomSheet: .overlays
            case .button: .action
            case .card: .layout
            case .checkbox: .dataInput
            case .checkboxCard: .dataInput
            case .checkboxGroup: .dataInput
            case .chip: .dataInput
            case .circularMeter: .indicator
            case .divider: .layout
            case .dotsIndicator: .indicator
            case .fileUpload: .dataInput
            case .formField: .dataInput
            case .icon: .visualAsset
            case .inputOTP: .dataInput
            case .popover: .overlays
            case .progressBar: .indicator
            case .progressBarIndeterminate: .indicator
            case .progressTracker: .indicator
            case .progressTrackerHorizontal: .indicator
            case .progressTrackerVertical: .indicator
            case .radioButton: .dataInput
            case .radioCard: .dataInput
            case .radioGroup: .dataInput
            case .ratingDisplay: .indicator
            case .ratingInput: .dataInput
            case .segmentedControl: .dataInput
            case .segmentedGauge: .indicator
            case .slider: .dataInput
            case .snackbar: .overlays
            case .spinner: .indicator
            case .stepper: .dataInput
            case .tab: .navigation
            case .tag: .layout
            case .textEditor: .dataInput
            case .textField: .dataInput
            case .textFieldAddons: .dataInput
            case .textLink: .action
            case .toggle: .dataInput
            }
        }

        private var illustration: Image? {
            switch self {
            case .avatar: .init(.avatar)
            case .awarenessCard: .init(.awarenessCard)
            case .badge: .init(.badge)
            case .button: .init(.button)
            case .bottomSheet: .init(.bottomSheet)
            case .card: .init(.card)
            case .checkbox: .init(.checkbox)
            case .checkboxCard: .init(.checkboxCard)
            case .checkboxGroup: .init(.checkbox)
            case .chip: .init(.chip)
            case .circularMeter: .init(.circleMeter)
            case .divider: .init(.divider)
            case .dotsIndicator: .init(.dotsIndicator)
            case .formField: .init(.formField)
            case .fileUpload: .init(.fileUpload)
            case .icon: .init(.icon)
            case .inputOTP: .init(.inputOTP)
            case .popover: .init(.popover)
            case .progressBar: .init(.progressBar)
            case .progressBarIndeterminate: .init(.progressBar)
            case .progressTracker: .init(.progressTracker)
            case .progressTrackerHorizontal: .init(.progressTracker)
            case .progressTrackerVertical: .init(.progressTracker)
            case .radioButton: .init(.radioButton)
            case .radioCard: .init(.radioCard)
            case .radioGroup: .init(.radioButton)
            case .ratingDisplay: .init(.ratingDisplay)
            case .ratingInput: .init(.ratingInput)
            case .segmentedControl: .init(.segmentedControl)
            case .segmentedGauge: .init(.segmentedGauge)
            case .slider: .init(.slider)
            case .snackbar: .init(.snackbar)
            case .spinner: .init(.spinner)
            case .stepper: .init(.stepper)
            case .tab: .init(.tab)
            case .tag: .init(.tag)
            case .textEditor: .init(.textEditor)
            case .textField: .init(.textField)
            case .textFieldAddons: .init(.textField)
            case .textLink: .init(.textLink)
            case .toggle: .init(.toggle)
            default: nil
            }
        }

        @ViewBuilder
        var illustrationView: some View {
            switch self {
            case .adaptativeStack: AdaptativeStackIllustrationView()
            default:
                ZStack {
                    if let illustration = self.illustration {
                        illustration
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    } else {
                        Image(.placeholder)
                            .resizable()
                            .aspectRatio(contentMode: .fit)

                        Text(self.name.acronym)
                            .font(.system(size: 50))
                            .foregroundStyle(Color.level1)
                            .bold()
                    }
                }
            }
        }

        @ViewBuilder
        var swiftUIComponent: some View {
            switch self {
            case .adaptativeStack: AdaptativeStackShowcaseView()
            case .avatar: AvatarShowcaseView()
            case .awarenessCard: AwarenessCardShowcaseView()
            case .badge: BadgeShowcaseView()
            case .bottomSheet: BottomSheetShowcaseView()
            case .button: ButtonShowcaseView()
            case .card: CardShowcaseView()
            case .checkbox: CheckboxShowcaseView()
            case .checkboxCard: CheckboxCardShowcaseView()
            case .checkboxGroup: CheckboxGroupShowcaseView()
            case .chip: ChipShowcaseView()
            case .circularMeter: CircularMeterShowcaseView()
            case .divider: DividerShowcaseView()
            case .dotsIndicator: DotsIndicatorShowcaseView()
            case .fileUpload: FileUploadShowcaseView()
            case .formField: FormFieldShowcaseView()
            case .icon: IconShowcaseView()
            case .inputOTP: InputOTPShowcaseView()
            case .popover: PopoverShowcaseView()
            case .progressBar: ProgressBarShowcaseView()
            case .progressBarIndeterminate: ProgressBarIndeterminateShowcaseView()
            case .progressTrackerHorizontal: ProgressTrackerShowcaseView(orientation: .horizontal)
            case .progressTrackerVertical: ProgressTrackerShowcaseView(orientation: .vertical)
            case .radioButton: RadioButtonShowcaseView()
            case .radioCard: RadioCardShowcaseView()
            case .radioGroup: RadioGroupShowcaseView()
            case .ratingDisplay: RatingDisplayShowcaseView()
            case .ratingInput: RatingInputShowcaseView()
            case .segmentedControl: SegmentedControlShowcaseView()
            case .segmentedGauge: SegmentedGaugeShowcaseView()
            case .slider: SliderShowcaseView()
            case .snackbar: SnackbarShowcaseView()
            case .spinner: SpinnerShowcaseView()
            case .stepper: StepperShowcaseView()
            case .tab: TabShowcaseView()
            case .tag: TagShowcaseView()
            case .textEditor: TextEditorShowcaseView()
            case .textField: TextFieldShowcaseView()
            case .textLink: TextLinkShowcaseView()
            case .toggle: ToggleShowcaseView()
            default: EmptyView()
            }
        }

        @ViewBuilder
        var uiKitComponent: some View {
            #if os(iOS)
            switch self {
            case .adaptativeStack: AdaptativeStackComponentUIViewController()
            case .badge: BadgeComponentUIViewController()
            case .button: ButtonComponentUIViewController()
            case .bottomSheet: BottomSheetComponentUIViewController()
            case .card: CardComponentUIViewController()
            case .checkbox: CheckboxComponentUIViewController()
            case .checkboxGroup: CheckboxGroupComponentUIViewController()
            case .chip: ChipComponentUIViewController()
            case .divider: DividerComponentUIViewController()
            case .formField: FormFieldComponentUIViewController()
            case .icon: IconComponentUIViewController()
            case .popover: PopoverComponentUIViewController()
            case .progressBar: ProgressBarComponentUIViewController()
            case .progressBarIndeterminate: ProgressBarIndeterminateComponentUIViewController()
            case .progressTracker: ProgressTrackerComponentUIViewController()
            case .radioButton: RadioButtonComponentUIViewController()
            case .radioGroup: RadioGroupComponentUIViewController()
            case .ratingDisplay: RatingDisplayComponentUIViewController()
            case .ratingInput: RatingInputComponentUIViewController()
            case .segmentedGauge: SegmentedGaugeComponentUIViewController()
            case .slider: SliderComponentUIViewController()
            case .snackbar: SnackbarComponentUIViewController()
            case .spinner: SpinnerComponentUIViewController()
            case .stepper: StepperComponentUIViewController()
            case .tab: TabComponentUIViewController()
            case .tag: TagComponentUIViewController()
            case .textEditor: TextEditorComponentUIViewController()
            case .textField: TextFieldComponentUIViewController()
            case .textFieldAddons: TextFieldAddonsComponentUIViewController()
            case .textLink: TextLinkComponentUIViewController()
            case .toggle: ToggleComponentUIViewController()
            default: EmptyView()
            }
            #else
            EmptyView()
            #endif
        }

        // MARK: - Static Properties

        static func allCases(
            for framework: Framework,
            familly: Familly
        ) -> [Self] {
            var values: [Self]

            switch framework {
            case .uiKit:
                values = self.allCases.filter {
                    $0 != .avatar &&
                    $0 != .awarenessCard &&
                    $0 != .circularMeter &&
                    $0 != .checkboxCard &&
                    $0 != .dotsIndicator &&
                    $0 != .fileUpload &&
                    $0 != .inputOTP &&
                    $0 != .progressTrackerHorizontal &&
                    $0 != .progressTrackerVertical &&
                    $0 != .radioCard &&
                    $0 != .segmentedControl
                }
            case .swiftUI:
                values = self.allCases.filter {
                    $0 != .progressTracker &&
                    $0 != .textFieldAddons
                }
            }

            return values.filter {
                familly == .all || $0.familly == familly
            }
        }
    }
}
