# SalaryCalculator (FinancePlanUA)

A personal salary allocation and expense-tracking iOS app built with **SwiftUI**, **SwiftData**, and **LocalAuthentication** (Face ID / Touch ID).

## Features

- **Salary Allocation Calculator:** Split monthly income across custom percentage-based categories (`Savings`, `Rent`, `Investments`, etc.) with live currency calculation and over-allocation (>100%) visual feedback.
- **Expense & Transaction Tracking:** Log transactions directly against budget categories via SwiftData `@Relationship` cascade models, inspect total spent per category, or browse all transactions chronologically.
- **Multi-Currency Support:** Supports `USD ($)`, `EUR (€)`, and `UAH (₴)` persisted via `@AppStorage`.
- **Biometric App Lock:** Optional Face ID / Touch ID (with device passcode fallback) powered by `LocalAuthentication` and Swift Concurrency (`async/await`).
- **Interactive UI:** Swipe-to-dismiss detail cards using SwiftUI gesture animations and completion callbacks, native `ContentUnavailableView` empty states, and monospaced financial typography.

## Tech Stack

- **UI:** SwiftUI (iOS 18.2+)
- **Persistence:** SwiftData (`@Model`, `@Query`, `@Relationship(deleteRule: .cascade)`, `ModelContainer`)
- **Preferences:** `@AppStorage`
- **Security:** `LocalAuthentication` (`LAContext` with `@MainActor` `async/await`)

## Getting Started

1. Clone the repository and open `FinancePlanUA.xcodeproj` in Xcode.
2. Select an iOS 18.2+ simulator or physical device and press `⌘R` to build and run.
