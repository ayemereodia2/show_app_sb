//
//  TransactionSection.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public struct TransactionSection: Identifiable, Equatable, Sendable {
    public let id: String
    public let date: Date
    public let title: String
    public let transactions: [Transaction]
}
