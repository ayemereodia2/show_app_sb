//
//  TransactionTypeTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb

final class TransactionTypeTests: XCTestCase {

    func testInitRawValueInsensitive_credit() {
        XCTAssertEqual(TransactionType(rawValue: "CREDIT"), .credit)
    }

    func testInitRawValueInsensitive_debit() {
        XCTAssertEqual(TransactionType(rawValue: "DEBIT"), .debit)
    }

    func testInitRawValueInsensitive_invalid() {
        XCTAssertNil(TransactionType(rawValue: "refund"))
        XCTAssertNil(TransactionType(rawValue: ""))
    }

    func testTitle() {
        XCTAssertEqual(TransactionType.credit.title, "Credit transaction")
        XCTAssertEqual(TransactionType.debit.title, "Debit transaction")
    }
}
