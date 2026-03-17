//
//  MockGetTransactionsUseCase.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import Foundation
@testable import App_Sb

final class MockGetTransactionsUseCase: GetTransactionsUseCase {

    enum Mode {
        case success([Transaction])
        case failure(Error)
    }

    private let mode: Mode

    init(mode: Mode) {
        self.mode = mode
    }

    func execute() async throws -> [Transaction] {
        switch mode {
        case .success(let txs):
            return txs
        case .failure(let error):
            throw error
        }
    }
}

