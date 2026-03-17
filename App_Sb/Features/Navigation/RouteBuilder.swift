//
//  RouteBuilder.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

enum RouteBuilder {
    @ViewBuilder
    static func build(route: AppRoute) -> some View {
        switch route {
        case .transactionDetails(let data):
          TransactionDetailsView(viewModel: TransactionDetailsViewModel(transaction: data))
        }
    }
}
