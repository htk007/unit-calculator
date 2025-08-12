# Audit Report & Action Plan

This document outlines the audit findings, proposed refactorings, and new feature ideas for the Unit Calculator application.

## 1. Audit & Refactor (PR-1)

### 1.1. Readability & Maintainability

*   **Refactor `UnitUtils.ets`:**
    *   [ ] Extract "magic number" conversion factors into named constants.
    *   [ ] Create a generic conversion function to reduce code duplication.
    *   [ ] Centralize rounding precision definitions.
    *   [ ] Improve type safety by avoiding `as` casting.
*   **Refactor `CalculatorComponent.ets`:**
    *   [ ] Dynamically generate calculator buttons from a data structure instead of hardcoding them.
    *   [ ] Simplify the `updateFromNumber` function by separating concerns (number input, clear, decimal).
*   **Code Style & Linting:**
    *   [ ] Introduce a linter (e.g., ESLint) with a strict ruleset to enforce consistent code style.
    *   [ ] Add a `.prettierrc` file for automated code formatting.
    *   [ ] Run the linter and formatter on the entire codebase.
*   **Remove Hardcoded Strings:**
    *   [ ] Move hardcoded strings from components to `string.json` resource files for localization and easier management.

### 1.2. Performance & Battery Use

*   **Optimize State Management:**
    *   [ ] In `CalculatorComponent.ets`, analyze the usage of `@State` and replace it with more performant decorators like `@Link` or `@Prop` where appropriate to minimize re-renders.
*   **Lazy Loading:**
    *   [ ] Investigate opportunities for lazy loading components or resources that are not immediately needed.

### 1.3. Security

*   **Input Sanitization:**
    *   [ ] Although the risk is low in a calculator app, review all user input handling to ensure it's robust and doesn't introduce vulnerabilities.
*   **Disable Logging in Production:**
    *   [ ] Remove all `console.log` statements from the production build to prevent leaking any potentially sensitive information.

### 1.4. Bug Fixes & Risky Code

*   **Error Handling:**
    *   [ ] Implement `try-catch` blocks around the `convertUnit` function call in `CalculatorComponent.ets` to handle conversion errors gracefully and display a user-friendly message.
*   **Edge Cases:**
    *   [ ] Test and handle edge cases in the calculator input, such as multiple decimal points, leading zeros, and very large numbers.

## 2. New Feature Ideas (Ranked)

Here is a list of potential new features, ranked by a combination of impact and effort (1-5, higher is better).

| Feature Idea | Description | Impact | Effort | Rank (Impact / Effort) |
| :--- | :--- | :--- | :--- | :--- |
| **1. Conversion History** | Save recent conversions for easy recall. | 4 | 2 | **2.0** |
| **2. Favorite Units** | Allow users to save their most frequently used unit pairs for quick access. | 4 | 3 | **1.33** |
| **3. Offline Currency Converter** | Add a currency converter with manually updatable exchange rates. | 5 | 4 | **1.25** |
| **4. Themes** | Allow users to choose between a light and dark theme. | 3 | 3 | **1.0** |
| **5. Scientific Calculator Mode** | Add a scientific calculator with functions like sin, cos, tan, log, etc. | 5 | 5 | **1.0** |

For this project, I will implement the following two features after the refactoring is complete:

*   **Conversion History:** This is a high-impact feature with relatively low effort.
*   **Favorite Units:** This is another high-impact feature that will significantly improve the user experience.

## 3. Testing & CI (PR-2)

*   **Unit Tests:**
    *   [ ] Write unit tests for all conversion functions in `UnitUtils.ets`.
    *   [ ] Write unit tests for the `CalculatorComponent.ets` logic.
    *   [ ] Achieve a target of >=70% test coverage.
*   **CI/CD:**
    *   [ ] Set up a GitHub Actions workflow to:
        *   Run the linter and type checker on every push.
        *   Run the unit tests on every push.
        *   (Optional) Build the application and run integration tests.

## 4. Documentation (Part of each PR)

*   **Update README.md:**
    *   [ ] Add a section on the app's architecture with a diagram.
    *   [ ] Add a section on feature flags (if any are introduced).
    *   [ ] Add a "Project ideas" section.
*   **Create New Documentation:**
    *   [ ] `CHANGELOG.md`: To be updated with each PR.
    *   [ ] `SECURITY.md`: To document the security policy.
    *   [ ] `CONTRIBUTING.md`: To provide guidelines for contributors.
