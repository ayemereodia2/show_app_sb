//
//  AppDependencyContainer.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import Foundation

class AppDependencyContainer {
    static let shared = AppDependencyContainer()

    private init() { }
    
   func makeRepository() -> TransactionProviding {
     let provider = LocalJSONTransactionProvider(bundle: .main, filename: "transaction-list", decoder: JSONDecoder())
        return provider
    }
  
  func makeTransactionSectionDateFormatter() -> TransactionDateFormatting {
    TransactionSectionDateFormatter()
  }
  
  func makeCalendar() -> Calendar {
    Calendar(identifier: .iso8601)
  }
}
