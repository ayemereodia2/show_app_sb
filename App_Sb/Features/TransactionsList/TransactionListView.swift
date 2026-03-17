//
//  TransactionListView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import SwiftUI

struct TransactionListView: View {
  @State var viewModel: TransactionsListViewModel
  @Environment(AppNavigation.self) private var coordinator
  
  var body: some View {
      content
      .navigationTitle(viewModel.viewTitle)
      .navigationBarTitleDisplayMode(.large)
      .background(.appPrimary)
      .navigationDestination(for: AppRoute.self) { route in
        RouteBuilder.build(route: route)
          .environment(coordinator)
      }
      .task {
        await viewModel.load()
      }
  }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingStateView()

        case .error(let message):
            ErrorStateView(
                title: viewModel.errorTitle,
                message: message,
                retryTitle: viewModel.tryAgainTitle,
                onRetry: { Task { await viewModel.retry() } }
            )

        case .loaded(let sections):
            if sections.isEmpty {
                EmptyStateView(
                  title: viewModel.emptyErrorTitle,
                  message: viewModel.emptyErrorMessage
                )
            } else {
              transactionSection(sections)
            }
        }
    }
  
  @ViewBuilder
  func transactionSection(_ sections: [TransactionSection]) -> some View {
    List {
      ForEach(sections) { section in
        Section {
          ForEach(section.transactions) { tx in
            Button {
              coordinator.push(AppRoute.transactionDetails(tx))
            } label: {
              TransactionRowView(viewModel: .init(transaction: tx))
            }
            .buttonStyle(.plain)
            .listRowInsets(EdgeInsets(top: Padding.medium, leading: Padding.xLarge, bottom: Padding.medium, trailing: Padding.xLarge))
          }
        } header: {
          Text(section.title)
            .font(.caption)
            .foregroundStyle(.primary)
            .padding(.top, Padding.medium)
        }
      }
    }
    .listStyle(.plain)
  }
}

