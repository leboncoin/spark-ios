# SparkComponentSelectionControls

The Spark Selection Controls is composed by five components:
- 1. Checkbox/CheckboxGroup
- 2. CheckboxCard/CheckboxCardGroup
- 3. RadioButton/RadioGroup
- 4. RadioCard/RadioCardGroup
- 5. Toggle/Switch

## Checkbox

### Overview

The checkbox/checkboxGroup are available on **UIKit** and **SwiftUI** and requires at least **iOS 17**.

It is a small square used to select or deselect multiple options in a list.

#### Implementation

- On SwiftUI, you need to use :
    - the ``SparkCheckbox`` View for a single checkbox.
    - the ``SparkCheckboxGroup`` View for a list of checkbox.
- On UIKit, you need to use :
    - the ``SparkUICheckbox`` which inherit from an UIControl for a single checkbox.
    - the ``SparkUICheckboxGroup`` which inherit from an UIControl for a list of checkbox.

#### Rendering

- Default :
![Component rendering.](checkbox_unselected.png)

- When the selection state value is .selected :
![Component rendering.](checkbox_selected.png)

- When the selection state value is .indeterminate :
![Component rendering with the indeterminate selection state.](checkbox_indeterminate.png)

- With a short title : 
![Component rendering with a short title.](checkbox_with_title.png)

- With a multiline title : 
![Component rendering with a multiline title.](checkbox_with_mutliline.png)

- When the disabled state is active : 
![Component rendering when isEnabled is false.](checkbox_disabled.png)

- A group : 
![Component rendering.](checkboxGroup.png)

### A11y

- If the *UIAccessibility.isReduceMotionEnabled* is true, no animation will be played when the isSelected value changed.
- If you not provide a text, you must set the **accessibilityLabel**.

### Resources

- Specification on [ZeroHeight](https://zeroheight.com/1186e1705/p/76f5a8-checkbox)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=127-1880)








## CheckboxCard

### Overview

The checkboxCard/checkboxCardGroup are available only on **SwiftUI** and requires at least **iOS 17**.

It is a selectable card used to select zero, one or many options from a list of choices.
The card displays a checkbox, a title, an optional description and an optional addon (text, logo, image, ...).
The whole card is tappable.

#### Implementation

- On SwiftUI, you need to use :
    - the ``SparkCheckboxCardGroup`` View for the list of cards, with the selection binding (a `Set` of the selected tags).
    - the ``SparkCheckboxCard`` View for each card of the group, identified by its tag.
- The orientation of the cards is set with ``sparkCheckboxCardOrientation(_:)`` on the group (*horizontal* by default). Do not mix the orientations in the same group.
- The checkbox can be hidden with ``sparkCheckboxCardIsCheckboxHidden(_:)`` on the group (*visible* by default).
- A card can be disabled with the `.disabled(true)` modifier. The whole group can be disabled too.
- The token values are available with `theme.component.selectionCard` (``SelectionCardToken``) to create a custom card.

```swift
struct MyView: View {
    let theme: SparkTheming.Theme = MyTheme()
    @State private var selection: Set<Int> = [0]

    var body: some View {
        SparkCheckboxCardGroup(selection: self.$selection) {
            SparkCheckboxCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
            SparkCheckboxCard(tag: 1, title: "Virement bancaire") {
                Image("logo")
            }
        }
        .sparkCheckboxCardOrientation(.vertical)
        .sparkTheme(self.theme)
    }
}
```

#### Rendering

- Horizontal :
![Component rendering with the horizontal orientation.](checkboxCard_horizontal.png)

- Vertical :
![Component rendering with the vertical orientation.](checkboxCard_vertical.png)

- With an addon :
![Component rendering with an addon.](checkboxCard_addon.png)

- When the disabled state is active :
![Component rendering when some cards are disabled.](checkboxCard_disabled.png)

### A11y

- Each card is a button with the **selected** trait when it is selected. Tapping a card toggles its selection. The checkbox is hidden for VoiceOver.
- If the group has no visible label, you must set the **accessibilityLabel** on the group.

### Resources

- Specification on [ZeroHeight](https://spark.adevinta.com/1186e1705/p/76f5a8-checkbox)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=71842-28249)

## RadioButton

### Overview

The radioButton/radioGroup are available on **UIKit** and **SwiftUI** and requires at least **iOS 17**.

It is a small circle used to select only one option from a list of choices.

#### Implementation

- On SwiftUI, you need to use :
    - the ``SparkRadioButton`` View for a single radioButton.
    - the ``SparkRadioGroup`` View for a list of radioButton.
- On UIKit, you need to use :
    - the ``SparkUIRadioButton`` which inherit from an UIControl for a single radioButton.
    - the ``SparkUIRadioGroup`` which inherit from an UIControl for a list of radioButton.

#### Rendering

- Default :
![Component rendering.](radioButton_selected.png)

- When the isSelected value is true :
![Component rendering.](radioButton_unselected.png)

- With a short title : 
![Component rendering with a short title.](radioButton_with_title.png)

- With a multiline title : 
![Component rendering with a multiline title.](radioButton_with_mutliline.png)

- When the disabled state is active : 
![Component rendering when isEnabled is false.](radioButton_disabled.png)

- A group : 
![Component rendering.](radioGroup.png)

### A11y

- If the *UIAccessibility.isReduceMotionEnabled* is true, no animation will be played when the selectionState value changed.
- If you not provide a text, you must set the **accessibilityLabel**.

### Resources

- Specification on [ZeroHeight](https://zeroheight.com/1186e1705/p/98058f-radio-button)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=127-6137)

## RadioCard

### Overview

The radioCard/radioCardGroup are available only on **SwiftUI** and requires at least **iOS 17**.

It is a selectable card used to select only one option from a list of choices.
The card displays a radio button, a title, an optional description and an optional addon (text, logo, image, ...).
The whole card is tappable.

#### Implementation

- On SwiftUI, you need to use :
    - the ``SparkRadioCardGroup`` View for the list of cards, with the selection binding.
    - the ``SparkRadioCard`` View for each card of the group, identified by its tag.
- The orientation of the cards is set with ``sparkRadioCardOrientation(_:)`` on the group (*horizontal* by default). Do not mix the orientations in the same group.
- The radio button can be hidden with ``sparkRadioCardIsRadioButtonHidden(_:)`` on the group (*visible* by default).
- A card can be disabled with the `.disabled(true)` modifier. The whole group can be disabled too.
- The token values are available with `theme.component.selectionCard` (``SelectionCardToken``) to create a custom card.

```swift
struct MyView: View {
    let theme: SparkTheming.Theme = MyTheme()
    @State private var selection = 0

    var body: some View {
        SparkRadioCardGroup(selection: self.$selection) {
            SparkRadioCard(tag: 0, title: "Carte bancaire", description: "Payez avec votre carte.")
            SparkRadioCard(tag: 1, title: "Virement bancaire") {
                Image("logo")
            }
        }
        .sparkRadioCardOrientation(.vertical)
        .sparkTheme(self.theme)
    }
}
```

#### Rendering

- Horizontal :
![Component rendering with the horizontal orientation.](radioCard_horizontal.png)

- Vertical :
![Component rendering with the vertical orientation.](radioCard_vertical.png)

- With an addon :
![Component rendering with an addon.](radioCard_addon.png)

- When the disabled state is active :
![Component rendering when some cards are disabled.](radioCard_disabled.png)

### A11y

- Each card is a button with the **selected** trait when it is selected. The radio button is hidden for VoiceOver.
- If the group has no visible label, you must set the **accessibilityLabel** on the group.
- Always pre-select one option.

### Resources

- Specification on [ZeroHeight](https://spark.adevinta.com/1186e1705/p/98058f-radio-button/t/9fe1b4f10a)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=71842-28249)

## Toggle/Switch

### Overview

The toggle/switch is available on **UIKit** and **SwiftUI** and requires at least **iOS 17**.

It is a control that toggles between on and off states.

#### Implementation

- On SwiftUI, you need to use the ``SparkToggle`` View.
- On UIKit, you need to use the ``SparkUISwitch`` which inherit from an UIControl.

#### Rendering

- Default :
![Component rendering.](toggle_on.png)

- When the isOn value is false :
![Component rendering.](toggle_off.png)

- With a short title : 
![Component rendering with a short title.](toggle_with_title.png)

- With a multiline title : 
![Component rendering with a multiline title.](toggle_with_mutliline.png)

- When the disabled state is active : 
![Component rendering when isEnabled is false.](toggle_disabled.png)

### A11y

- If the *UIAccessibility.isOnOffSwitchLabelsEnabled* is true, the icons will be displayed.
- If the *UIAccessibility.isReduceMotionEnabled* is true, no animation will be played when the isOn value changed.
- If the high contrasts is enabled, , the icons will be displayed.
- If you not provide a text, you must set the **accessibilityLabel**.

### Resources

- Specification on [ZeroHeight](https://zeroheight.com/1186e1705/p/58a2c6-switch)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=267-8340)
