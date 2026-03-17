//
//  TransactionsListViewModelTests.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import XCTest
@testable import App_Sb

@MainActor
final class TransactionsListViewModelTests: XCTestCase {

    func testLoad_success_setsLoadedState() async {
        let txs = makeTransactions()
        let useCase = MockGetTransactionsUseCase(mode: .success(txs))
        let vm = TransactionsListViewModel(
            useCase: useCase,
            dateFormatter: StubDateFormatter(),
            calendar: Calendar(identifier: .iso8601)
        )

        await vm.load()

        guard case .loaded(let sections) = vm.state else {
            return XCTFail("Expected loaded state")
        }

        XCTAssertEqual(sections.count, 2) // 2 different days in makeTransactions()
        XCTAssertEqual(sections.first?.title, "SECTION")
        XCTAssertEqual(sections.first?.transactions.count, 2) // 2 txs on the newer day
    }

    func testLoad_failure_setsErrorState() async {
      let useCase = MockGetTransactionsUseCase(mode: .failure(TransactionProviderError.decodingFailed))
        
        let vm = TransactionsListViewModel(
            useCase: useCase,
            dateFormatter: StubDateFormatter(),
            calendar: .current
        )

        await vm.load()

        guard case .error(let message) = vm.state else {
            return XCTFail("Expected error state")
        }

        XCTAssertEqual(message, "Unable to load transactions.")
    }
  
    func testMakeSections_groupsByStartOfDay_andSortsNewestFirst() async {
      let txs = makeTransactions()
      var cal = Calendar(identifier: .iso8601)
      cal.timeZone = TimeZone(secondsFromGMT: 0)!
      
        let useCase = MockGetTransactionsUseCase(mode: .success(txs))
        let vm = TransactionsListViewModel(
            useCase: useCase,
            dateFormatter: StubDateFormatter(),
            calendar: cal
        )

        let sections = vm.makeSections(from: txs)

        XCTAssertEqual(sections.count, 2)

         
        XCTAssertTrue(sections[0].date > sections[1].date)

         
        let firstDates = sections[0].transactions.map { $0.postedDate }
        XCTAssertEqual(firstDates, firstDates.sorted(by: >))
    }

    // MARK: - Helpers

    private func makeTransactions() -> [Transaction] {
        
        let tz = TimeZone(secondsFromGMT: 0)!
        var cal = Calendar(identifier: .iso8601)
        cal.timeZone = tz

        func date(_ y: Int, _ m: Int, _ d: Int, _ h: Int, _ min: Int) -> Date {
            cal.date(from: DateComponents(year: y, month: m, day: d, hour: h, minute: min))!
        }

        let t1 = Transaction(
            id: "1",
            type: .debit,
            merchantName: "A",
            description: nil,
            amount: Money(value: 5, currency: "CAD"),
            postedDate: date(2021, 3, 30, 12, 0),
            fromAccount: "Visa",
            fromCardNumber: "4537350001688012"
        )

        let t2 = Transaction(
            id: "2",
            type: .credit,
            merchantName: "B",
            description: "Payment",
            amount: Money(value: 200.20, currency: "CAD"),
            postedDate: date(2021, 3, 30, 9, 30),
            fromAccount: "Visa",
            fromCardNumber: "4537350001688004"
        )

        let t3 = Transaction(
            id: "3",
            type: .debit,
            merchantName: "C",
            description: nil,
            amount: Money(value: 7, currency: "CAD"),
            postedDate: date(2021, 3, 29, 18, 0),
            fromAccount: "Visa",
            fromCardNumber: "4537350001688012"
        )

        return [t3, t2, t1] 
    }
}
