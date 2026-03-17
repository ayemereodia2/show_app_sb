//
//  MockTransactionProvider.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation
@testable import App_Sb

final class MockTransactionProvider: TransactionProviding {
  enum Mode {
    case success([Transaction])
    case failure(Error)
  }
  
  var mode: Mode
  
  init(mode: Mode) {
    self.mode = mode
  }
  
  func fetchTransactions() async throws -> [Transaction] {
    switch mode {
    case .success(let txs): return txs
    case .failure(let err): throw err
    }
  }
}
