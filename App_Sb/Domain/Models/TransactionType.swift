//
//  TransactionType.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public enum TransactionType: String, Codable, CaseIterable, Sendable {
    case debit = "DEBIT"
    case credit = "CREDIT"

    public var title: String {
        switch self {
        case .credit: return "Credit transaction"
        case .debit: return "Debit transaction"
        }
    }
}
