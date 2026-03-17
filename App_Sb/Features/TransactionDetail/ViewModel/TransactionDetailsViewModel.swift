//
//  TransactionDetailsViewModel.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import Foundation

class TransactionDetailsViewModel {
  // MARK: properties
  private let transaction: Transaction
  let topImage = ImageConstants.success.rawValue
  let fromHeading = AppStrings.TransactionsDetails.from
  let amountHeading = AppStrings.TransactionsDetails.amount
  let buttonTitle = AppStrings.TransactionsDetails.close
  let viewTitle = AppStrings.TransactionsDetails.title
  let firstCollapsedText = AppStrings.TransactionsDetails.firstText
  let secondCollapsedText = AppStrings.TransactionsDetails.secondText
  
  init(transaction: Transaction) {
    self.transaction = transaction
  }
  
  var transactionType: String {
    "\(transaction.type.rawValue.capitalized) \(AppStrings.TransactionsDetails.transaction)"
  }
  
  var senderName: String {
    transaction.fromAccount
  }
  
  var amountFormatted: String {
    transaction.amount.value.formatted(.currency(code: transaction.amount.currency))
  }
  
}
