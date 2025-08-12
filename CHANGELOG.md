# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0] - 2025-08-12

### Added
- Created `docs/audit-report.md` with a full project audit and action plan.
- Added ESLint and Prettier for code quality and consistency.
- Created `CHANGELOG.md`, `SECURITY.md`, and `CONTRIBUTING.md`.

### Changed
- **Refactored `UnitUtils.ets`**:
  - Extracted conversion factors and decimal counts into `UnitConstants.ts`.
  - Created a generic conversion function to reduce code duplication.
  - Centralized rounding precision definitions.
- **Refactored `CalculatorComponent.ets`**:
  - Dynamically generate calculator buttons from a data structure.
  - Simplified input handling logic by separating concerns.
- **Improved Error Handling**:
  - Added `try-catch` blocks to handle conversion errors gracefully.
- **Centralized Strings**:
  - Moved hardcoded UI strings to `string.json` resource file.
- Updated `README.md` with a new architecture section.

## [1.0.0] - Initial Release
- Initial release of the Unit Calculator application.
