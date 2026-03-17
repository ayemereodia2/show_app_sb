//
//  TransactionsListViewState.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public enum TransactionsListViewState: Equatable {
    case idle
    case loading
    case loaded([TransactionSection])
    case error(String)
}
