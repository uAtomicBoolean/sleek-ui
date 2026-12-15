# Changelog

All notable changes to this project are documented in this file.

## [2.0.2](https://github.com/uAtomicBoolean/sleek-ui/releases/tag/2.1.0) - 2026-12-15

**Minimum compatible Slint version: 1.19.0**

### Added

- Add a new `UVolumeLevel` widget. (240841cacd94bcd0306539c2399088ee3a188e7a)

## [2.0.2](https://github.com/uAtomicBoolean/sleek-ui/releases/tag/2.0.2) - 2026-12-09

**Minimum compatible Slint version: 1.19.0**

### Fixes

- Programmatically changing `USelect.current-index` now correctly updates the `selected-value/text` properties. (#124)

## [2.0.1](https://github.com/uAtomicBoolean/sleek-ui/releases/tag/2.0.1) - 2026-12-07

**Minimum compatible Slint version: 1.19.0**

### Fixes

- External updates to value are not reflected in `UInputNumber`. (#121)

## [2.0.0](https://github.com/uAtomicBoolean/sleek-ui/releases/tag/2.0.0) - 2026-11-28

**Minimum compatible Slint version: 1.19.0**

> [!WARNING]
> This release contains breaking changes!
> A breaking change is signaled with the ⚠ icon.

### Features

- Add accessibility properties to the `UTabs` widget. (c68c8c9b054632c45b007797f9b22914da7477a7)
- A `UTabData` struct representing a tab has been added. (#96)
- ⚠ Icons can now be used in `UTabs` tabs, with `tabs` being a list of `UTabData` instead of `string` now. (#96)
- Add a new `options-spacing` property in `URadio` to manage the spacing between each radio. (#102)
- The `UMenuSubmenu` widget is now animated. This can be disabled with the `UMenuSubmenu.enable-animation` property. (bbf86c4053eff09ef508b42eb25a4fd5c47aed80)
- The `UMenuLink` background is now animated when selected. (878a0c81fd38168fe2335e17cac4bf6fb8797c2f)
- Add a new `UInteractiveBase.enable-animations` property to easily disable all the widget's default animations. (8ff7c610e0f5c568562d9811545aef2af05e131d)
- Add a light background when hovering the non-selected tabs in `UTabs`. (#109)
  - This helps seeing which tab is hovered in some environments.
- Improve focus management in `UInteractiveBase`. (#107)
- Add the `undo()` and `redo()` functions on `UInput` and `UInputNumber`. (#108)
- A new `track-color` property is available on `ULineProgress`. (b15bdea37682e2fc486a4c151a2b0a72146e4cc0)
- All the enums and structs used by the widgets are now exported from `@sleek-ui/common.slint`. (#97)
  - This includes the `UTagPreset`, `UProgressDirection` and `UPosition` enums that weren't exported before.
- The `UTabs.tabs-alignment` property now uses Slint's `LayoutAlignment` enum, which adds the `center`, `end`, `space-between`, `space-around` and `space-evenly` alignments. (#97)

### Refactors

- ⚠ Rename the `ButtonInterface` widget to `UInteractiveBase`. (#110)
  - This new name better fits what the widget does, and follows the naming convention of the library with the `U` prefix.
- Deprecate the `set-focus()` and `release-focus()` functions on `UInteractiveBase`. (#113)
- `UScrollView` now uses the `key-pressed(event)` handler instead of `capture-key-pressed(event)`. (78a7d7a066d63e9797ed7257d9489d45f91a9283)
- `UScrollView` now accepts the `key-pressed` event when it is one of the navigation keys, otherwise it rejects it. (78a7d7a066d63e9797ed7257d9489d45f91a9283)
  - Coupled with the `key-pressed()` handler, it allows an inner scrollview to get the keyboard events without moving the outer scrollview.
- Deprecate the old `scroll-x/y-to()` and `scroll-x/y-by()` functions in `UScrollView`. (#108)
- Set the default value of `UOptionData.enabled` to `true`. (#99)
- ⚠ Use kebab case everywhere to unify the names of properties, functions, etc. (7a9dcfa905e1fb26bb2ff8b715bd1773a51f8158)
- ⚠ Rename the `UDivider.t-thickness` property to `UDivider.thickness`. (33a3242c5efb02387b218cc44cbe01897df7fc67)
- The arrow keys in `USlider` now only increment / decrement the value by `step`. The `Home` and `End` keys set the value to its maximum and minimum. (75f37610ef488a262b68f05c47b8caef43ace6dc)
- ⚠ Rename the `UMenu.current-link` property to `UMenu.default-link` and update the documentation. (f0283c6f367440c2dc951ed97be9eb652ac7a2f2)
- ⚠ Return the step's index instead of its name in `UBreadcrumb.step-clicked()`. (d550fd3855f05038cbc5f6c7ea5ee7cb4d21d551)
- ⚠ The `UTabs.tabs` and `UTabs.tabs-alignment` properties are now `in` properties instead of `in-out`. (c68c8c9b054632c45b007797f9b22914da7477a7)
- Remove background animations on `USelect` options. (901cfaa701ce9520a34fbb6a4e63443a13001297)
- Improve the borders in the `URadioButton` widget. (#100)
- Deprecate all the `i-` properties (except `i-color`) in both `UInput` and `UInputNumber`. (#108)
- Move all the structs and enums in `common/` to harmonize the code of all the widgets. (#97)
- Rename the `ProgressDirection` enum to `UProgressDirection` to follow the naming convention of the library with the `U` prefix. (#97)
- Merge the `UCircleProgressGapPosition` and `UTooltipPosition` enums into a single `UPosition` enum. (#97)
- ⚠ Rename the `IconTextPlacement` enum to `UIconTextPlacement`. (#97)
- ⚠ Remove the `URadioButtonVariant`, `UTagVariant` and `UMenuVariant` exports from `@sleek-ui/widgets.slint`. (#97)
  - They must now be imported from `@sleek-ui/common.slint`.

### Fixes

- Fix the `UButton` and `UIconButton` themes in danger mode, loading mode, or both. (#104)
- Fix the `UTooltip`'s text not being displayed. (75b03df19c87b2b5bfa604b761eef436135d96f1)
- Improve accessibility and add missing `@tr()` in multiple widgets. (e82ff85b9d2ec610f31dd043c54412b3265311ef)
- Show the bottom buttons bar of `UModal` if both accept and cancel buttons are disabled. (ae3696b1189ff0cbbaa54a4ab9a8b0c57726d04c)
- Set `USwitch.accessible-checked` to `self.checked`. (ba4a07ea75e9737e384b95db388490807a705059)
- Use the same icons in `UNotification` as `UAlert` for the different states. (a1694c112e8c3b6d299dbe5223be320349621770)
- Add missing `event` argument in `UInteractiveBase` callbacks. (37e4618bf11d282b04bc91f48cf5f1a2f87f6f99)
- Fix window not resizable when using `ULineProgress` due to a fixed size. (#119)

### Documentation

- The `UScrollView` page has been moved into a new `Views` menu group. (ff95c9dc31263ba6dab4deb77ca2655c2ac51c70)
- Explain how the keyboard navigation works in `UScrollView`. (#98)
- Warn that the `UOptionData.enabled` attribute doesn't have any effect in the `URadioButton` widget. (#101)
- Fix the `UAppThemeConfig` import path in the theming page. (#97)
- Document the `track-color` property from `UCircleProgress`. (b15bdea37682e2fc486a4c151a2b0a72146e4cc0)
- Update the `UTabs` and `UTooltip` pages to point to the new `@sleek-ui/common.slint` import. (#97)
- Add the `Structs` and `Enums` pages to document all the structs and enums available in `@sleek-ui/common.slint`. (#97)
  - Both pages are in a new `Common types` menu group, which replaces the `Structs` group.
  - The `UOptionData` page has been merged into the new `Structs` page.
- Fix the name of the `error` variant in the `UAlert` page, it was documented as `danger`. (#97)