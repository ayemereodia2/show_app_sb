//
//  LocalJSONTransactionProviderTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb
@MainActor
final class LocalJSONTransactionProviderTests: XCTestCase {

    func testFetchTransactions_returnsMappedDomainTransactions() async throws {
      let provider =  LocalJSONTransactionProvider(bundle: Bundle(for: Self.self), filename: "transaction-list", decoder: JSONDecoder())

        let txs = try await provider.fetchTransactions()

        XCTAssertFalse(txs.isEmpty)
        XCTAssertNotNil(txs.first?.id)
        XCTAssertEqual(txs.first?.amount.currency, "CAD")
    }

    func testFetchTransactions_missingFile_throwsFileNotFound() async {
      let provider =  LocalJSONTransactionProvider(bundle: Bundle(for: Self.self), filename: "does-not-exist", decoder: JSONDecoder())

        do {
            _ = try await provider.fetchTransactions()
            XCTFail("Expected error to be thrown")
        } catch let error as TransactionProviderError {
            XCTAssertEqual(error, .fileNotFound("does-not-exist.json"))
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    func testFetchTransactions_invalidJson_throwsDecodingFailed() async {
  
      let provider =  LocalJSONTransactionProvider(bundle: Bundle(for: Self.self), filename: "transaction-list-invalid", decoder: JSONDecoder())

        do {
            _ = try await provider.fetchTransactions()
            XCTFail("Expected error to be thrown")
        } catch let error as TransactionProviderError {
            XCTAssertEqual(error, .decodingFailed)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}
