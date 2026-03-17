//
//  Transaction.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation


public struct Transaction: Identifiable, Equatable, Codable, Hashable, Sendable {
  
    public let id: String
    public let type: TransactionType
    public let merchantName: String
    public let description: String?
    public let amount: Money
    public let postedDate: Date
    public let fromAccount: String
    public let fromCardNumber: String


    public var maskedCardNumber: String {
        let last4 = String(fromCardNumber.suffix(4))
        return "••••\(last4)"
    }
  
  public static func == (lhs: Transaction, rhs: Transaction) -> Bool {
    lhs.id == rhs.id
  }
}
