//
//  TransactionTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb


final class TransactionTests: XCTestCase {

    func testMaskedCardNumber_usesLast4Digits() {
        let tx = Transaction(
            id: "abc",
            type: .debit,
            merchantName: "Test",
            description: nil,
            amount: Money(value: 10.00, currency: "CAD"),
            postedDate: Date(timeIntervalSince1970: 0),
            fromAccount: "Momentum Regular Visa",
            fromCardNumber: "4537350001688012"
        )

        XCTAssertEqual(tx.maskedCardNumber, "••••8012")
    }

    @MainActor
    func testEquatable_comparesAllFields() {
        let date = Date(timeIntervalSince1970: 123)
        let a = Transaction(
            id: "1",
            type: .credit,
            merchantName: "Merchant",
            description: "Payment",
            amount: Money(value: 5, currency: "CAD"),
            postedDate: date,
            fromAccount: "A",
            fromCardNumber: "1111"
        )

        let b = Transaction(
            id: "1",
            type: .credit,
            merchantName: "Merchant",
            description: "Payment",
            amount: Money(value: 5, currency: "CAD"),
            postedDate: date,
            fromAccount: "A",
            fromCardNumber: "1111"
        )
      
        XCTAssertEqual(a, b)
    }
}

