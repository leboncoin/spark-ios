# SparkComponentFormField

The Spark FormField provide context to your form elements easily, unifying an a proper way to show a label, required marker, description, help & status messages or counter in any input/field components. 

## Overview

The component is available on **UIKit** and **SwiftUI** and requires at least **iOS 17**.

### Implementation

- On SwiftUI, you need to use the ``SparkFormField`` View (``FormFieldView`` is deprecated).
- On SwiftUI, the contents (title, description, helper, counter) are set either all with **Strings** or all with **custom views** (slots). It is not possible to mix Strings and slots in the same init.
- On SwiftUI, the counter **must be** a ``SparkFormFieldCounter`` (other views are not supported).
- On SwiftUI, the clear button is displayed by the form field when a `clearAction` is set on the init.

### Configuration (SwiftUI)

- ``sparkFormFieldState(_:)``: the ``FormFieldState`` (default, info, success, alert, error). It sets the helper color and icon.
- ``sparkFormFieldIsRequired(_:)``: displays the required marker after the title.
- ``sparkFormFieldRequiredStyle(_:)``: the ``FormFieldRequiredStyle`` of the marker, **\*** or **(required)**.
- `disabled(_:)`: dims the texts of the form field.
- On UIKit, you need to use the ``FormFieldUIView`` UIView.

### Rendering

With a title and description
![Component rendering.](component.png)

With a title and helper
![Component rendering.](component_helper.png)

With a counter (only for TextField & TextEditor/TextView) 
![Component rendering.](component_counter.png)

With a clear button 
![Component rendering.](component_clear_button.png)

With all the addons (title, required marker, description, clear button, helper and counter)
![Component rendering.](component_full.png)

### Token

If you need to create a custom form field component, you can use the ``FormFieldToken`` struct, available from the theme with `theme.component.formField`, to access theme-based style values.

The ``FormFieldToken`` provides:
- **Colors** (``FormFieldToken/Colors``): title, required marker, description, clear button, helper and counter color tokens
- **Typography** (``FormFieldToken/Typography``): title, required marker, description, clear button, helper and counter font tokens
- **Opacity** (``FormFieldToken/Opacity``): opacity of the texts when the form field is disabled
- **Layout** (``FormFieldToken/Layout``): spacing between the subviews
- **Size constants** (``FormFieldToken/Size``): size of the helper image and the clear button icon

> Tip: If you only need specific tokens, you can use the individual categories directly. For example, use `theme.component.formField.colors` if you only need color tokens.

## A11y

### Order

The reading order is as follows:
- Title
- Clear Button
- Description (SwiftUI only)
- Content
- Helper
- Secondary Helper

### Label

#### Default Value

The **require** value (*) and the **clear button** buttons *accessibility labels* using **localization** (english and french only).

The default values are:

- Require: 
    - English: **Mandatory**
    - French: **Obligatoire**

- Clear Button: 
    - English: **Clear**
    - French: **Effacer**

#### Override Value

You can update accessibility Label and Value:
- UIKit: ``FormFieldUIView`` then override the **.accessibilityLabel** and **.accessibilityValue** on subviews:
    - ``FormFieldUIView/titleLabel``
    - ``FormFieldUIView/clearButton``
    - ``FormFieldUIView/helperLabel``
    - ``FormFieldUIView/secondaryHelperLabel``

- SwiftUI (``SparkFormField``): use the slot inits and set the accessibility directly on your views.

- SwiftUI (deprecated ``FormFieldView``):
    - Title: ``FormFieldView/titleAccessibilityLabel(_:)``
    - Clear Button: ``FormFieldView/clearButtonAccessibilityLabel(_:)``
    - Helper: ``FormFieldView/helperAccessibilityLabel(_:)``
    - Secondary Helper: ``FormFieldView/secondaryHelperAccessibilityLabel(_:)``
    - Secondary Helper (Value):``FormFieldView/secondaryHelperAccessibilityValue(_:)``

## Resources

- Specification on [ZeroHeight](https://zeroheight.com/1186e1705/p/423a01-form-field)
- Design on [Figma](https://www.figma.com/design/0QchRdipAVuvVoDfTjLrgQ/Spark-Component-Specs?node-id=44899-1278)
- Discussion on [Slack](https://adevinta.slack.com/archives/C071PA3MWAK)


