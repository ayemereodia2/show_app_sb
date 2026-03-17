# Transactions App (Take-Home Assessment)

A simple iOS app that displays a list of transactions and allows the user to view transaction details.

This project was built with scalability and maintainability in mind, treating the assignment like a real production task.

---

## Requirements Covered

✅ Display a list of transactions  
✅ Load transactions from local `transaction-list.json`  
✅ Each transaction shows merchant name/description and amount  
✅ Tapping a transaction opens a details screen  
✅ Details screen shows correct title + checkmark color based on CREDIT/DEBIT  
✅ Expandable/collapsible ToolTip component (Show more / Show less)  
✅ Close button dismisses details and returns to the list  
✅ Unit tests included

---

## Tech Stack

- Swift
- SwiftUI (programmatic UI)
- MVVM Architecture
- Async/Await for data loading
- XCTest for unit testing

---

## Folder Structure

App/
AppEntry/
- AppDependencyContainer
- AppNavigation
- AppRoute
- RootView

Features/
  TransactionsList/
  - TransactionsListView.swift
  - TransactionsListViewModel.swift

  TransactionDetails/
  - TransactionDetailsView.swift
  - TransactionDetailsViewModel.swift
  - ToolTipView.swift

Domain/
  Models/
  - Transaction.swift
  - TransactionType.swift
  - Money.swift (if used)

UseCases/
- GetTransactionsUseCase.swift 

Data/
Repository/
- TransactionProviding.swift
- LocalJSONTransactionProvider.swift

DTOs/
- TransactionDTO.swift
- TransactionListDTO.swift
- AmountDTO.swift

Common/
Resources/
ReusableViews/
ViewExtensions/
Formatting/
- CurrencyFormatter.swift
- DateFormatter+Extensions.swift

UIComponents/
- ToolTipView.swift (if shared)

Tests/
DataTests/
ViewModelTests/

## Architecture Overview

The project is structured using a layered approach:

### Data Layer
Responsible for loading and decoding transactions from `transaction-list.json`.

- `TransactionsRepository` protocol
- `LocalJSONTransactionsRepository` implementation
- DTO models for decoding JSON

### Domain Layer
Contains business-safe models used by the UI.

- `Transaction`
- `TransactionType`
- `Money`

### Presentation Layer (Features)
SwiftUI screens and view models.

- Transaction List
- Transaction Details
- ExpandCollapseTextView component

---

## UI Notes

- Transactions are grouped by `posted_date` into date sections.
- Card numbers are masked (last 4 digits only).
- Amounts are formatted as currency.

---

## Unit Tests

Unit tests cover:
- JSON decoding
- Repository behavior (loading and mapping)
- Grouping/sorting logic (if applicable)
- ViewModel state transitions

To run tests:
1. Open the project in Xcode
2. Press **Cmd + U**

---

## Assumptions Made

- The transaction details screen is presented by pushing unto a navigation stack with a **Close** button to dismiss or Nav back button to dismiss.
- Currency formatting is based on the `currency` field in the JSON.
- If `description` is missing, the UI falls back to showing `from_account` in the list row subtitle.

---

## What I Would Do Next (If Given More Time)

- Add snapshot/UI tests for Transaction Details and ToolTip expand/collapse
- Add accessibility audit (VoiceOver labels, Dynamic Type testing)
- Add localization support
- Replace local JSON repository with a real API client (without UI changes)
- Add analytics hooks for screen views and tooltip interaction
- More UI polish
- Separation into independent modules


---

## How to Run

1. Open the `.xcodeproj` file
2. Select an iPhone simulator
3. Press **Run (Cmd + R)**

---

## Author

Built by: **David Odia**

