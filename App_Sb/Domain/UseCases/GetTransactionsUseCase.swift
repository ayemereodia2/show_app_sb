//
//  GetTransactionsUseCase.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import Foundation

public protocol GetTransactionsUseCase {
    func execute() async throws -> [Transaction]
}

public struct DefaultGetTransactionsUseCase: GetTransactionsUseCase {
    private let provider: TransactionProviding

    public init(provider: TransactionProviding) {
        self.provider = provider
    }

    public func execute() async throws -> [Transaction] {
        try await provider.fetchTransactions()
    }
}
