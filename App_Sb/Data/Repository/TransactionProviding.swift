//
//  TransactionProviding.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public protocol TransactionProviding {
    func fetchTransactions() async throws -> [Transaction]
}
