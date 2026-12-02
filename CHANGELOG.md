# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

## [0.11.0] - 2026-12-02

### Changed
- The tab order section offers no button that would move a tab ahead of one declared with keystone_ui's `stays_first: true`.
- The gem requires keystone_ui 0.117.0 or later.

### Fixed
- The theme preview's sample fields take ids of their own on each side and in each appearance section, so a page showing both sections repeats no id.

## [0.10.2] - 2026-10-21

### Fixed
- `keystone_theme_mode` returns the mode picked with keystone_ui's theme toggle in that browser before the saved mode, as `keystone_theme_attributes` already did, so a layout that marks its page dark from it follows the toggle.

## [0.10.1] - 2026-10-21

### Fixed
- The person's and the account's Appearance sections render in an app that compiles ERB templates with Herb, the Rails 8.2 default, where the theme settings template was refused for closing each colour role's group outside the block that opened it.

## [0.10.0] - 2026-10-16

### Changed
- The theme editor's Colors, Typography and Other groups in the person's and the account's Appearance sections are keystone_ui disclosures that are closed when the section opens, so Save and Reset are reached without scrolling past every field, in place of the open groups 0.9.0 showed with no closed disclosure around them.
- A group holding a setting refused on Save opens, so the refusal shows under that setting.
- Each colour role shows its name once with its light and dark pickers side by side under it, labelled Light and Dark, in place of a full label such as `--card-foreground, dark` on each picker.
- The name of each colour role labels its pair of pickers for a screen reader in place of a separate `aria-label`.
- The editor and the preview are laid out by the width the section is given, not the window's, so in a half-width settings column the preview sits under the fields instead of being squeezed beside them.
- The preview sits beside the fields where the section is 56rem wide or wider, under them from 32rem, and under Edit and Preview tabs below 32rem, in place of side by side on a window 64rem wide or wider and tabs below it.

### Fixed
- Picking a colour template card or changing a Custom accent, surface or text picker after a preset card in the person's or the account's Appearance section puts every theme field back to the saved theme, so Save keeps the template or the Custom colours instead of the preset.
- The same picks remove every variable the theme editor script set on the page's root element, so the page shows the saved theme again, and an app that copied the script before this release replaces its copy with the gem's.
- A template or Custom colours saved with theme fields that hold any preset's values are saved over those fields, so the pick is kept even by a copy of the script from before this release.

## [0.9.0] - 2026-10-15

### Added
- Each change to a theme field in the person's and the account's Appearance sections is drawn on the whole page before saving, by setting that setting's `--ks-*` variables on the page's root element.
- The theme editor script reads which variables each setting sets from the theme roles list, written into the section, so the browser sets the variables the palette style tag writes.
- A changed `primary`, `secondary` or `destructive` colour also sets the hover colour the style tag derives from it.
- A changed dark value sets only the `-dark` variables, so it shows only where the page is drawn dark.
- Colours, corner radius, spacing, border width, letter spacing, fonts, font weights and the shadow are drawn before saving, with the shadow drawn only once all six shadow settings hold a value.
- A value the browser cannot draw leaves the page as it was, and is still sent to the theme check on Save.
- Leaving the section without saving removes every variable the script set, so the next page is drawn in the saved theme.
- The install generator copies the theme editor script, and the update generator copies it when the app has none.
- The person's Appearance section shows a preview of keystone_ui's card, buttons in each style, a form, a table, a line chart and a sidebar navigation list, drawn once on a light side and once on a dark side from sample data the gem holds.
- Unsaved theme changes show in the preview, with a chart colour redrawing its line chart and a sidebar colour changing its navigation list.
- On a phone-width screen the person's Appearance section shows an Edit tab and a Preview tab from keystone_ui's tab switcher, and the template picker script shows the picked tab's panel, so an app that copied the script before this release replaces its copy with the gem's.
- Picking a preset card in the person's or the account's Appearance section draws the preset on the whole page before saving, and on the preview in the person's section, so an app that copied the template picker script before this release replaces its copy with the gem's.
- The person's Appearance section has a Reset button that fills every theme field, the page and the preview from the picked preset card, or from the saved theme when no preset card is picked, and saves nothing.
- Emptying a theme field removes the variables the theme editor script set for it, so the page draws that setting from the saved theme again.
- The person's and the account's Appearance sections show the theme fields' current values, saved or not, as a `:root` block and a `.dark` block in shadcn/ui's variable names, in a read-only Export text area that Save does not send.
- A Copy button beside the export copies it through keystone_ui's clipboard script with no request to the server, and where the browser refuses to copy it tells the person to select the text instead.
- An exported theme pasted back into the paste box and saved keeps every value it held, and a value holding a semicolon or a curly brace is left out of the export.
- The account's Appearance section shows the theme preview, the Edit and Preview tabs on a phone-width screen and the Reset button the person's section has, and shows none of them while the app turns off account colours.
- Following a link out of the person's or the account's Appearance section after changing a theme field holds the Turbo visit and asks on the page, through keystone_ui's modal, whether to leave without saving or to stay.
- Closing or reloading the page after changing a theme field asks the browser to show its own leave-page warning.
- Leaving with no theme field changed, after resetting to the saved theme, or by saving asks nothing.
- A picked colour card, a changed Custom accent, surface or text picker, a picked Mode and a picked Look also ask before leaving without saving, in the person's and the account's Appearance sections.
- Picking a colour card, Mode or Look and then picking the saved one again asks nothing on leaving.
- Text in the paste box asks before leaving without saving, and a paste box that is empty or holds only spaces asks nothing.
- Changing either Members choose switch in the account's Appearance section asks before leaving without saving, and changing it back asks nothing.
- The question on leaving shows in an Appearance section that offers no colours, so a changed Mode or Look asks there too.
- The question on leaving says the changes are not saved yet, in place of the theme changes, since a colour card, Mode, Look, the paste box or a Members switch also raises it.

### Changed
- The gem requires keystone_ui-styles 0.23.0 or later, so the preview's light side stays light and a dark value changes only the dark side while the page itself is drawn dark.
- The gem requires keystone_ui 0.47.0 or later, whose line chart takes light or dark from the nearest `data-theme` and redraws when the theme's variables change.
- The template picker script sits on an element around the person's and the account's Appearance forms and their tabs instead of on each form itself.
- On a screen 64rem wide or wider the person's Appearance fields and the preview sit side by side.
- The person's and the account's Appearance sections show the theme fields after the quick choices, with no closed disclosure around them.
- The theme fields are grouped into Colors, Typography and Other, with each colour role's foreground beside it and its light and dark pickers side by side.
- Each font field suggests the app's `theme_fonts` and the system fonts the gem offers.
- One appearance editor script, registered as `keystone-ui--preferences--appearance-editor`, now fills, draws, resets and exports the theme fields in both Appearance sections in place of the template picker and theme editor scripts, so an app must register it for the sections to work.
- The install generator copies only the appearance editor script, and the update generator copies it into an app that has none and leaves the template picker and theme editor scripts an app copied before, which the app may remove with their registrations.

### Fixed
- The paste box in the person's and the account's Appearance sections is tied to its "Paste a theme" label, so it can be found by that label and screen readers announce it.
- Each theme setting typed as text, such as `--radius` or `--font-sans`, is tied to its label.
- The account's Appearance fields carry ids apart from the person's, so the two sections can share a page.
- A save the theme check refuses in the person's or the account's Appearance section shows the theme values that were sent in the theme fields instead of the saved ones, and a refused paste stays in the paste box.
- When an Appearance section opens with theme fields that differ from the saved theme, as after a refused save, the appearance editor script draws those values on the page, so an app that copied the script before this release replaces its copy with the gem's.
- Leaving an Appearance section warns whenever a theme field differs from the saved theme, so leaving after a refused save warns, where it used to compare against the values the page opened with.
- A sent colour the theme check refuses is shown in a plain text field instead of the colour picker, so it reaches no style attribute on the page.
- The refusal is also written under the theme setting it names, unless the save carried a pasted theme, which is what the check read.
- Opening an Appearance section with theme values in its address still shows the saved theme.

## [0.8.0] - 2026-10-15

### Added
- The person's Appearance section has a paste box in its Theme section that saves a theme in shadcn/ui's variable names as the person's colours, keeping the 32 shadcn colour roles from a `:root` block and a `.dark` block and ignoring every other declaration, selector and rule.
- A pasted colour is saved only when it is a hex colour or an `rgb()`, `hsl()` or `oklch()` colour written with plain numbers, and is otherwise refused with a message naming the role.
- A paste over 20,000 characters, a paste containing `url(` or `@import`, and a paste with no shadcn colour role are refused with a message, and nothing is saved.
- A pasted theme is saved as `{ "theme": { "<role>": { "light": ..., "dark": ... } } }` under the `colours` key, holding only the checked colours and never the pasted text.
- The Theme section says a saved theme, pasted or typed by hand, is the person's own theme and selects no template for it.
- `keystone_palette_style_tag` writes a saved theme on every page as a `:root, html:root[data-look]` rule after the palette, setting each theme role's `--ks-*` variables from its light value and their `-dark` partners from its dark value, so a theme's colours win over a look's colours.
- A role with no dark value keeps today's dark colour, and the accent, neutral and danger hover colours are derived from `primary`, `secondary` and `destructive` with `color-mix`.
- A saved theme is checked again before it is written, and a theme holding a colour that fails the check, or that is not a set of roles each holding light and dark colours, is not written.
- The written theme rule is kept in `Rails.cache` under the colours row's versioned cache key and the writer's version.
- A pasted theme also keeps shadcn's `--radius`, `--spacing`, `--letter-spacing`, `--font-sans`, `--font-serif`, `--font-mono` and the six `--shadow-*` settings, plus `border-width`, `font-heading` and four `font-weight-*` settings, each from the `:root` block only.
- A shape or type value is saved only when it matches its kind, a length as a number followed by `px`, `rem` or `em` or zero, a font list as comma-separated plain font names, a font weight as a whole hundred from 100 to 900, and a shadow opacity as a number from 0 to 1, and is otherwise refused with a message naming the setting.
- The new `theme_fonts` setting, empty by default, lists the fonts the app serves that a theme may name, beside a fixed list of system fonts.
- A font a theme names that is neither in `theme_fonts` nor a system font is dropped from its list, a list left with no font is refused, and no font is ever loaded from another site.
- Every page sets a saved theme's corner radius, spacing, border width, letter spacing, body, heading and mono fonts, font weights and one shadow on surfaces, overlays and menus onto keystone_ui-styles' variables.
- A theme's mono font is also written to Tailwind's `--default-mono-font-family`, which keystone_ui-styles draws code with.
- For a person who saved a look of their own, the look's shape and type win over the theme's while the theme's colours still win over the look's.
- The cached theme rule's key includes whether the person saved a look of their own, and the writer's version is now 2.
- The person's Theme section has a disclosure, closed at first, listing every theme setting as its own field, with a light and a dark colour picker for each colour role, filled with the person's saved theme.
- Changing a theme field and saving keeps the fields as the person's theme, leaving out any field left blank, and checks and refuses each value exactly as a pasted one.
- The theme fields are saved only when they differ from the saved theme, so a template, the Accent, Surface and Text pickers and a paste save as before.
- The person's Theme section offers keystone_ui-looks' six preset themes as option cards after the templates, each showing its light primary and secondary colours as swatches.
- Saving a preset theme keeps only its name, as `{ "preset_name": "harbor" }` under the `colours` key, and every page looks the preset up in keystone_ui-looks, so a preset changed in a later release reaches everyone who picked it.
- A preset's values are checked as a saved theme's are before they are written, and its written rule is kept in `Rails.cache` under the preset's name and the keystone_ui-looks version.
- Picking a preset card fills the theme fields with its values through the template picker script, and the fields show a saved preset's values.
- Theme fields sent holding the picked or the saved preset's values save the picked card, and changing one after picking a preset saves the person's own theme in place of the preset.
- A saved preset name keystone_ui-looks no longer has draws the account's colours and theme, or the app's defaults when the account has none or its own preset is the missing one, and writes one warning to the log naming the owner and the preset.
- A template or preset name the catalogue does not have is refused with a message naming the preset themes, and nothing is saved.
- The template picker script also sets a colour picker's typed colour field when it sets that picker's colour.
- The account's Appearance section has the paste box, the six preset theme cards and the theme fields the person's section has, and saves a pasted theme, a preset name or theme fields changed by hand as the account's colours, with the same checks and refusals as a person's.
- A member with no colours of their own, and every member while the account turns off members choosing their own colours, sees the account's theme or preset.
- A saved theme holding a value that no longer passes the theme check, or that is not a set of roles each holding light and dark values, draws the account's colours and theme, or the app's defaults when the account has none or its own theme is the one that fails, and writes one warning to the log naming the owner and the first setting that fails, or saying the theme is not a set of roles.

### Changed
- keystone_ui-looks 0.4.0 or later is required, the first release with preset themes.
- keystone_ui-styles 0.18.0 or later is required, since each theme role names the `--ks-*` variables it will set.
- keystone_ui 0.43.0 or later is required, the first release whose colour picker takes a typed `rgb()`, `hsl()` or `oklch()` colour.

### Fixed
- The boot check's message and the README's steps for moving off keystone_ui-colors remove keystone_ui-colors before running the update generator, since the generator boots the app and the boot check refuses to boot while keystone_ui-colors is loaded.

## [0.7.0] - 2026-10-15

### Added
- `keystone_palette_style_tag` writes the accent and surface shades and the custom background and text colours for the signed-in person as a `<style>` tag, with the CSS variable names keystone_ui-colors writes, so a layout that calls it keeps working unchanged.
- Colours are read from the `colours` key through the same person-then-account choice and `Rails.cache` entries as a table's layout, so a second page view reads no colour rows.
- A saved accent or surface that is not a palette name or a six-digit hex, and a saved text colour that is not a six-digit hex, draws the configured default for that colour, so a saved value cannot add CSS rules to a page.
- `default_accent`, `default_surface`, `default_background` and `default_text` settings give the colours a person with nothing saved and a visitor who is not signed in see, and the `default` template is built from them.
- A settings_hub section, `keystone_ui/preferences/settings/appearance` with `KeystoneUi::Preferences::PickAppearance`, lets a person pick Default, one of the five colour templates or Custom with an accent, a surface and a text colour, saved under the `colours` key, with the same look and behaviour as keystone_ui-colors' colour settings.
- Saving Default in the appearance section removes the person's saved colours, so the account's colours or the app's defaults apply again.
- The appearance section refuses, with a message and nothing saved, a template not in the catalogue, a Custom colour that is neither a six-digit hex nor a palette name, and any save of colours while the account sets the colours for everyone, when it also says so instead of offering the colours.
- `keystone_ui:preferences:install` copies the template picker script, which sets the colour pickers as soon as a template is picked, into `app/javascript/controllers/keystone_ui/preferences/theme_settings_controller.js`.
- `keystone_ui:preferences:update` copies the template picker script into an app that installed an earlier version, and leaves the file alone when the app already has it.
- The appearance section offers Light, Dark and System, and Custom to a person who may choose their own colours or whose colours draw a background other than white, with the same look as keystone_ui-colors' mode control, and saves the mode under the `mode` key.
- A saved mode is read only from the person's own row and given to keystone_ui through its theme mode supplier, so every page the person opens is marked with it whether or not their account lets members choose colours, and a visitor who is not signed in gets the new `default_mode` setting.
- A mode other than Light, Dark, System or Custom is refused with a message, and nothing is saved.
- Saving in the appearance section clears keystone_ui's theme toggle cookie through settings_hub's `after_settings_change` hook, which the `ComponentPreferences` concern now defines, so the saved mode shows on the next page.
- The appearance section offers a look, with the same look as keystone_ui-colors' look control: the app's own look first under the new `app_look_label` setting, which defaults to "Classic", then every look registered with keystone_ui, with the person's saved look selected, saved under the `look` key.
- Saving the app's own look removes the person's saved look, so the account's look or the app's default look applies again.
- A saved look is read through the same person-then-account choice as the colours and given to keystone_ui through its look supplier, so every page the person opens is marked with it, and a saved look the app no longer registers is passed over for the account's look or the app's default look.
- A look name keystone_ui does not register is refused with a message, and nothing is saved.
- The new `user_looks` setting, true by default, turns off a person's own looks when false: the section offers no look, a save ignores a look sent with it, and a person's saved look is passed over for the account's look or the app's default look.
- The appearance section offers no look when the app registers none.
- A settings_hub account section, `keystone_ui/preferences/settings/account_appearance` with `KeystoneUi::Preferences::PickAccountAppearance`, lets an admin pick the account's template or custom colours and the account's look, with the same look as keystone_ui-colors' account picker, saved under the account's `colours` and `look` keys.
- The account section has a switch for whether members choose their own colours and a separate switch for whether members choose their own look, both on until an admin turns them off, saved in the `members_choose` column of the account's `colours` and `look` rows.
- The account section refuses, with a message and nothing saved, a template not in the catalogue, a Custom colour that is neither a six-digit hex nor a palette name, a look the app does not register, and a save with no account.
- While the account turns off members choosing their own look, every member sees the account's look, their appearance section offers no look, and a look they send is ignored.
- The new `account_colors` setting, true by default, turns off accounts' and members' colours when false: neither section offers colours, every page draws the configured defaults, and colours sent to either section are refused with a message.
- The new `account_looks` setting, true by default, turns off accounts' looks when false: the account section offers no look, a look sent to it is ignored, and a saved account look is not applied.
- A controller that declares `keystone_host_colors`, with the same name and the same `only:` and `except:` options as keystone_ui-colors' declaration, draws its pages in the app's default colours, mode and look whatever the signed-in person or their account saved, while a choice made with keystone_ui's theme toggle in that browser still sets light or dark there.
- `keystone_ui:preferences:update` copies a migration that copies every keystone_ui-colors theme preference into the `colours`, `mode` and `look` rows of the same owner, with the account's two members-choose switches, so every person and account keeps the colours, mode and look they saved.
- The copy keeps a row an owner already has for a key, does nothing in an app without keystone_ui-colors' table, changes nothing when run a second time or rolled back, and reads keystone_ui-colors' table in batches.
- A saved template keystone_ui-looks no longer has draws the account's colours, or the configured defaults, instead of raising an error, and the appearance section shows no template selected for it and still saves a new one.
- A saved accent or surface name keystone_ui-looks no longer has draws the configured default accent or surface instead of raising an error.
- Each of these fallbacks writes one warning to the app's log naming the owner's type and id and the missing name.
- An app that loads keystone_ui-colors beside keystone_ui-preferences stops at boot with `KeystoneUi::Preferences::ColorsCheck::Error`, whose message names keystone_ui-colors as the gem to remove and the update generator as the step to run first.

### Changed
- Requires keystone_ui-looks 0.3.0 or later, which supplies the colour palettes, the shade generator and the named colour templates.

## [0.6.0] - 2026-10-13

### Changed
- Requires keystone_ui 0.41.0 or later, the first release that can declare a tab outside any group.

### Fixed
- The tab order section lists a tab declared with keystone_ui's `navigation_tab` as one row among the groups, with the group Up and Down buttons, instead of as a group label with a single tab row under it.
- Moving a tab declared outside any group saves it in the order by its label alone, with no list of tabs.

## [0.5.0] - 2026-10-10

### Added
- A settings_hub section, `keystone_ui/preferences/settings/navigation_placement` with `KeystoneUi::Preferences::PickNavigationPlacement`, lets a person choose Top, Left or Right for the desktop navigation, saved under the `navigation` key, and refuses any other placement with a message.
- A settings_hub section, `keystone_ui/preferences/settings/navigation_order` with `KeystoneUi::Preferences::PickNavigationOrder`, lists the navigation's groups and the tabs a person may see in their current order, moves a group or tab up or down with buttons that save at once, and resets to the declared order.

### Changed
- Requires keystone_ui 0.38.0 or later, the first release with navigation groups and a saved navigation order.
- Saving a navigation placement keeps the person's saved tab order, and saving a tab order keeps their placement.
- When the account turns off members-choose for the `navigation` key, the placement and tab order sections say the account sets the navigation and offer no save, and a placement, tab order or reset sent anyway is refused with a message and saves nothing.

## [0.4.1] - 2026-10-07

### Fixed
- The install migration no longer adds an owner index that the owner and component key index already covers, and `keystone_ui:preferences:update` copies a migration that drops it from an app that installed an earlier version.

## [0.4.0] - 2026-10-07

### Added
- The layout lookup keeps each owner's row for a component key, or the fact that there is none, in `Rails.cache`, so a second view of a page makes no query for it, and a row clears its entry when it is saved.
- The save address refuses a body that is not a JSON object, a body larger than `max_value_bytes` (10,000 by default), and a component key that is not 1 to 64 letters, digits and underscores, answering 422 and saving nothing.

## [0.3.0] - 2026-10-07

### Added
- `config.name_component(key, name)` gives a component key the name the account layouts settings section shows for it, which otherwise shows the key in words.

## [0.2.0] - 2026-10-07

### Added
- With `current_account_method` set, an account can keep its own layout for a component key and a members-choose switch, and a table shows the person's own layout when the account lets members choose, otherwise the account's, otherwise its default.
- A person whose account does not let members choose sees no Columns menu, and their saves are refused.
- A settings_hub account section, `keystone_ui/preferences/settings/account_layouts` with `KeystoneUi::Preferences::PickAccountLayouts`, sets each key's members-choose switch and makes the admin's layout the account's.

## [0.1.0] - 2026-10-06

### Added
- An install generator that copies a migration for one saved value per owner and component key, with a members-choose switch on by default.
- A save address for each component key that keeps the signed-in person's JSON object, replacing what they saved before.
- A lookup that hands keystone_ui the signed-in person's saved value and save address for a data table's key.
- `current_owner_method` and `authentication_method` settings naming the host's signed-in person and sign-in check.
