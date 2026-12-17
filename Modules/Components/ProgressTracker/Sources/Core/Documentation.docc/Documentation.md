# SparkComponentProgressTracker

A progress tracker component is a visual navigation element typically used to display progress or guide user through a multi-step process.

## Overview

A **Progress tracker** shows the steps of a process and the user's current position. It indicates what's completed, in progress, or upcoming.

The component is available on **SwiftUI** and requires at least **iOS 17**.

### Implementation

- ``SparkHProgressTracker``: the **horizontal** and **interactive** progress tracker. The user can tap on the current step or on the previous steps. The indicators are always **large**.
- ``SparkVProgressTracker``: the **vertical** and **non-interactive** progress tracker. The center of each indicator is aligned with the first line of its label.

Each step is a ``SparkProgressTrackerItem`` identified by a unique **tag** (same logic as the `SparkTab`):
- the **indicator** can be a content of the specification (``ProgressTrackerIndicatorContent``: automatic, empty, icon, text) or a custom view,
- the **label** can be a text, a custom view or nothing.

```swift
struct MyView: View {
    let theme: SparkTheming.Theme = MyTheme()
    @State private var selection = 2

    var body: some View {
        SparkHProgressTracker(selection: self.$selection) {
            SparkProgressTrackerItem(tag: 1, text: "Shipping")
            SparkProgressTrackerItem(tag: 2, indicator: .icon(Image(systemName: "creditcard")), text: "Payment")
            SparkProgressTrackerItem(tag: 3) {
                Image(systemName: "star")
            } label: {
                Text("Review")
            }
        }
        .sparkTheme(self.theme)
        .sparkProgressTrackerIntent(.support)
        .sparkProgressTrackerVariant(.tinted)
        .sparkProgressTrackerIsSeparatorHidden(false)
    }
}
```

The configuration is set with the view modifiers:
- `sparkProgressTrackerIntent(_:)`: the ``ProgressTrackerIntent`` (default: *support*),
- `sparkProgressTrackerVariant(_:)`: the ``ProgressTrackerVariant`` (default: *tinted*),
- `sparkProgressTrackerIndicatorSize(_:)`: the ``ProgressTrackerIndicatorSize`` of the ``SparkVProgressTracker`` (default: *large*),
- `sparkProgressTrackerIsSeparatorHidden(_:)`: hide the track between the indicators (default: *false*),
- `sparkProgressTrackerIsUpcomingStepSelectable(_:)`: allow the user to tap on the upcoming steps of the ``SparkHProgressTracker`` (default: *false*, only the current and previous steps are interactive),
- `disabled(_:)`: on the progress tracker or on a ``SparkProgressTrackerItem``.

The styling values are available on ``ProgressTrackerToken`` with `theme.component.progressTracker`.

> Note: ``ProgressTrackerView`` and ``ProgressTrackerUIControl`` are **deprecated**. Use ``SparkHProgressTracker`` or ``SparkVProgressTracker`` instead.

### Rendering

#### Orientations

![Horizontal progress tracker.](progress_tracker_horizontal.png)

![Vertical progress tracker.](progress_tracker_vertical.png)

#### Intents

![Support intent.](progress_tracker_intent_support.png)

![Neutral intent.](progress_tracker_intent_neutral.png)

![Success intent.](progress_tracker_intent_success.png)

#### Variants

![Tinted variant.](progress_tracker_variant_tinted.png)

![Outlined variant.](progress_tracker_variant_outlined.png)

#### Indicator sizes (vertical)

![Small indicator.](progress_tracker_size_small.png)

![Medium indicator.](progress_tracker_size_medium.png)

![Large indicator.](progress_tracker_size_large.png)

#### Separator hidden

![Separator hidden.](progress_tracker_separator_hidden.png)

#### Custom indicator and label

![Custom indicator and label.](progress_tracker_custom.png)

### Resources

- Specification on [ZeroHeight](https://zeroheight.com/1186e1705/p/549af2-progress-tracker)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=41021-14133)
