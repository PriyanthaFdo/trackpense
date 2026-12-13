## 2.6.0
- Added a privacy policy page at `docs/index.html`
- Added a dedicated Google Play Store icon asset
- Redesigned the transaction form with a card-based layout, improved inputs, and income/expense selection cards
- Updated the app color palette, card styling, transaction list appearance, and summary bar to match the new theme
- Added a tap ripple to transaction cards

## 2.5.0
- Rebranded the app as **Ember FTL** (full name: EmberHurricane Finance Transaction Logger)
  - Android application ID changed to `com.emberhurricane.ftl` for the Play Store release
  - Launcher label, in-app title, web manifest/title, and Windows binary (`EmberFTL.exe`) and file properties updated
  - Internal Dart package name remains `trackpense`; existing databases are unaffected

### 2.4.1
- Fixed cursor jumping when pressing backspace in the amount field on the transaction form
- Replaced custom `DecimalTextInputFormatter` and `CommaSeparatedInputFormatter` with the `number_text_input_formatter` package

## 2.4.0
- Added a summary bar to the transaction list page showing income/expense totals for the visible period
- Refactored transaction list widgets into a dedicated `widgets/` folder under the list page
- Added a new launcher icon across Android, web, and Windows (adaptive icon with monochrome support)
- Simplified color usage by replacing `lighten`/`darken` color extensions with dedicated `AppColors` variants

## 2.3.0
- Updated dependencies:
  - `get_it` 7.7.0 -> 9.3.0
  - `go_router` 16.3.0 -> 18.1.4
  - `loading_indicator` 3.1.1 -> 4.0.2
  - `flutter_lints` 5.0.0 -> 6.0.0
- Updated Android build toolchain:
  - Gradle 9.5.0 -> 9.9.2
  - Android Gradle Plugin 9.3.1 -> 9.5.3
  - Kotlin 2.4.20 -> 2.4.21
- Updated GitHub Actions to current major versions (`actions/checkout` v7, `actions/upload-artifact` v7, `actions/download-artifact` v8, and `softprops/action-gh-release` v3)
- Fixed `flutter_lints` 6.0.0 double-dash warnings in the transaction form

## 2.2.0
- Fixed the notes text field showing its character count twice
- Upgraded Flutter 3.44.5 -> 3.50.1
  - Migrated from deprecated `flutter/material.dart` imports to the `material_ui` package
  - Updated `drift_flutter` to 0.3.1 and refreshed Drift web database files
  - Fixed Android build issues (Gradle wrapper and plugin updates)
- Web debug launch now runs on fixed port 8080
- Added tests for notes text sanitization
- Added Dependabot for weekly pub, Gradle and GitHub Actions dependency updates (targeting `dev`)

## 2.1.0 
- Text in notes field will now be sanitized before being stored during create and update. Sanitization steps are as follows;
    1. All text will be split into 3 groups - 'pre-text', 'text', 'post-text'.
    2. 'pre-text' is all white space before the first non white space character. If this contains at least one `\n` character, this group will be reduced to a single `\n` character. Else this entire group will be discarded.
    3. 'text' is all text from the first non white space character up to the last non white character. This group will be preserved as-is.
    4. 'post-text' is all white space characters after the last non white space character. This group will be discarded regardless of what is contained.

# 2.0.0
- Major refactor to feature-based clean architecture
- Migrated codebase to clean architecture with feature-based organization
- Added project overview documentation for new developers and agents
- Updated README and archived AI planning docs
- Added build tool script to fetch Drift web database files
- Fixed Drift web files to match pinned versions
- Removed unused scaffolding from the refactor
- Bug fixes:
  - Restored form validation before saving transactions
  - Fixed transaction list to show newest first
  - Allow clearing notes when editing transactions
  - Moved UI side effects out of build on home screen
  - Fixed card date column overflowing at large text sizes 

<hr />

## 1.1.1
 - Debug and release build versions from local and GitHub will now use same keystore. Therefore do not need to uninstall current app in any case when switching between release builds

## 1.1.0
 - Income/Expense is now selected with a switch instead of radio buttons.
 - Date and time can now be set to any day within the last 7 days.
 - Improved styling on cards
 - Added new field to include any required notes
 - Cannot edit dateTime of entries older than 7 days