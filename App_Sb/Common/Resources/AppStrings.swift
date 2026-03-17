//
//  AppStrings.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import Foundation
enum AppStrings {
    enum TransactionsList {
        static let title = "Transactions"
        static let errorTitle = "Couldn’t load transactions"
        static let tryAgain = "Try again"
        static let emptyTitle = "No transactions"
        static let emptyMessage = "You don’t have any transactions yet."
        static let transactionNotFound = "Transactions file not found."
        static let decodingError = "Unable to load transactions."
        static let generalError = "Something went wrong. Please try again."
        static let loading = "Loading transactions…"
    }
  
  enum TransactionsDetails {
    static let from = "From"
    static let amount = "Amout"
    static let close = "Close"
    static let title = "Transaction Details"
    static let firstText = "Transactions are processed Monday to Friday (excluding holidays)."
    static let secondText = "Transactions made before 8:30 pm ET Monday to Friday (excluding holidays) will show up in your account the same day."
    static let transaction = "transaction"
    static let more = "Show more"
    static let less = "Show less"
  }
}
