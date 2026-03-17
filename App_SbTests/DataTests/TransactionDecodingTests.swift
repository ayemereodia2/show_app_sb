//
//  TransactionDecodingTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb

final class TransactionDecodingTests: XCTestCase {

    func testDecodeTransactionListDTO_fromFixture() throws {
        let data = try loadFixture(named: "transaction-list")

        let decoded = try JSONDecoder().decode(TransactionListDTO.self, from: data)

        XCTAssertEqual(decoded.transactions.count, 2)
        XCTAssertEqual(decoded.transactions.first?.merchantName, "Mb - Cash Advance To - 1785")
        XCTAssertEqual(decoded.transactions.first?.transactionType, "DEBIT")
        XCTAssertEqual(decoded.transactions.first?.amount.currency, "CAD")
    }

    // MARK: - Helpers

    private func loadFixture(named name: String) throws -> Data {
        let bundle = Bundle(for: Self.self)
        guard let url = bundle.url(forResource: name, withExtension: "json") else {
            XCTFail("Missing fixture: \(name).json")
            throw NSError(domain: "Fixture", code: 1)
        }
        return try Data(contentsOf: url)
    }
}

