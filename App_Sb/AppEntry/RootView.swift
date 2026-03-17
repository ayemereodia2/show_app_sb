//
//  AppRootView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI


struct RootView: View {
    @State private var coordinator = AppNavigation()
    @State private var listViewModel: TransactionsListViewModel
    private let container: AppDependencyContainer

    init(container: AppDependencyContainer = .shared) {
        self.container = container
      _listViewModel = State(initialValue: TransactionsListViewModel(
        useCase: DefaultGetTransactionsUseCase(provider: container.makeRepository()),
        dateFormatter: container.makeTransactionSectionDateFormatter(),
        calendar: container.makeCalendar()
      ))
    }

  var body: some View {
    NavigationStack(path: $coordinator.path) {
      TransactionListView(
        viewModel: listViewModel
      )
      .environment(coordinator)
    }
  }
}
