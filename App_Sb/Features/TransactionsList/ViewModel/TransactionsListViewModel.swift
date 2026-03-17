//
//  TransactionsListViewModel.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

@MainActor
@Observable
public final class TransactionsListViewModel {
    // MARK: - properties
    private(set) var state: TransactionsListViewState = .idle
    private let dateFormatter: TransactionDateFormatting
    private let useCase: GetTransactionsUseCase
    private let calendar: Calendar
    let viewTitle = AppStrings.TransactionsList.title
    let errorTitle = AppStrings.TransactionsList.errorTitle
    let tryAgainTitle = AppStrings.TransactionsList.tryAgain
    let emptyErrorTitle = AppStrings.TransactionsList.emptyTitle
    let emptyErrorMessage = AppStrings.TransactionsList.emptyMessage
    var coordinator: AppNavigation?
    // MARK: - init
    public init(
        useCase: GetTransactionsUseCase,
        dateFormatter: TransactionDateFormatting,
        calendar: Calendar
    ) {
        self.useCase = useCase
        self.dateFormatter = dateFormatter
        self.calendar = calendar
    }

    public func load() async {
        state = .loading
        do {
            let transactions = try await useCase.execute()
            let sections = makeSections(from: transactions)
            state = .loaded(sections)
        } catch {
            state = .error(Self.userFacingMessage(for: error))
        }
    }

    public func retry() async {
        await load()
    }

    // MARK: - section
  public func makeSections(from transactions: [Transaction]) -> [TransactionSection] {
    
    let grouped = Dictionary(grouping: transactions) { tx -> Date in
      calendar.startOfDay(for: tx.postedDate)
    }
    
    let sortedDays = grouped.keys.sorted(by: >)
    
    return sortedDays.map { day in
      let txs = (grouped[day] ?? [])
        .sorted { $0.postedDate > $1.postedDate }
      
      let title = dateFormatter.sectionTitle(for: day)
      return TransactionSection(
        id: isoDayId(for: day),
        date: day,
        title: title,
        transactions: txs
      )
    }
  }

    private func isoDayId(for date: Date) -> String {
        let comps = calendar.dateComponents([.year, .month, .day], from: date)
        let y = comps.year ?? 0
        let m = comps.month ?? 0
        let d = comps.day ?? 0
        return String(format: "%04d-%02d-%02d", y, m, d)
    }

    private static func userFacingMessage(for error: Error) -> String {
        if let providerError = error as? TransactionProviderError {
            switch providerError {
            case .fileNotFound:
                return AppStrings.TransactionsList.transactionNotFound
            case .decodingFailed:
                return AppStrings.TransactionsList.decodingError
            }
        }
        
        return AppStrings.TransactionsList.generalError
    }
}
