//
//  TransactionMappingTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb

final class TransactionMappingTests: XCTestCase {

    func testMapping_toDomain_success() throws {
        let dto = TransactionDTO(
            key: "abc",
            transactionType: "DEBIT",
            merchantName: "Test Merchant",
            description: "Bill payment",
            amount: AmountDTO(value: Decimal(string: "200.20")!, currency: "CAD"),
            postedDate: "2021-05-31",
            fromAccount: "Momentum Regular Visa",
            fromCardNumber: "4537350001688012"
        )

        let tx = try dto.toDomain()

        XCTAssertEqual(tx.id, "abc")
        XCTAssertEqual(tx.type, .debit)
        XCTAssertEqual(tx.merchantName, "Test Merchant")
        XCTAssertEqual(tx.description, "Bill payment")
        XCTAssertEqual(tx.amount.currency, "CAD")
        XCTAssertEqual(tx.amount.value, Decimal(string: "200.20")!)
        XCTAssertEqual(tx.maskedCardNumber, "••••8012")
    }

    func testMapping_invalidTransactionType_throws() {
        let dto = TransactionDTO(
            key: "abc",
            transactionType: "REFUND",
            merchantName: "Test Merchant",
            description: nil,
            amount: AmountDTO(value: 5, currency: "CAD"),
            postedDate: "2021-05-31",
            fromAccount: "Momentum Regular Visa",
            fromCardNumber: "1111"
        )

        XCTAssertThrowsError(try dto.toDomain()) { error in
            XCTAssertEqual(error as? TransactionMappingError, .invalidTransactionType("REFUND"))
        }
    }

    func testMapping_invalidDate_throws() {
        let dto = TransactionDTO(
            key: "abc",
            transactionType: "CREDIT",
            merchantName: "Test Merchant",
            description: nil,
            amount: AmountDTO(value: 5, currency: "CAD"),
            postedDate: "31-05-2021", // wrong format
            fromAccount: "Momentum Regular Visa",
            fromCardNumber: "1111"
        )

        XCTAssertThrowsError(try dto.toDomain()) { error in
            XCTAssertEqual(error as? TransactionMappingError, .invalidPostedDate("31-05-2021"))
        }
    }

    func testMapping_descriptionOptional_keepsNil() throws {
        let dto = TransactionDTO(
            key: "abc",
            transactionType: "CREDIT",
            merchantName: "Test Merchant",
            description: nil,
            amount: AmountDTO(value: 5, currency: "CAD"),
            postedDate: "2021-03-30",
            fromAccount: "Momentum Regular Visa",
            fromCardNumber: "4537350001688004"
        )

        let tx = try dto.toDomain()
        XCTAssertNil(tx.description)
    }
}
