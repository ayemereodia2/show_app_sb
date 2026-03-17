//
//  TransactionDTO.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public struct TransactionDTO: Decodable {
    public let key: String
    public let transactionType: String
    public let merchantName: String
    public let description: String?
    public let amount: AmountDTO
    public let postedDate: String
    public let fromAccount: String
    public let fromCardNumber: String

    private enum CodingKeys: String, CodingKey {
        case key
        case transactionType = "transaction_type"
        case merchantName = "merchant_name"
        case description
        case amount
        case postedDate = "posted_date"
        case fromAccount = "from_account"
        case fromCardNumber = "from_card_number"
    }
}

public extension TransactionDTO {
  
  func toDomain(dateParser: DateParsing = ISOPostedDateParser()) throws  -> Transaction {
    
    guard let type = TransactionType(rawValue: transactionType) else {
      throw TransactionMappingError.invalidTransactionType(transactionType)
    }
    
    guard let date = dateParser.parse(postedDate) else {
      throw TransactionMappingError.invalidPostedDate(postedDate)
    }
    
    return Transaction(
      id: key,
      type: type,
      merchantName: merchantName,
      description: description,
      amount: Money(value: amount.value, currency: amount.currency),
      postedDate: date,
      fromAccount: fromAccount,
      fromCardNumber: fromCardNumber
    )
  }
}


public enum TransactionMappingError: Error, Equatable {
    case invalidTransactionType(String)
    case invalidPostedDate(String)
}
