//
//  AppRoute.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation
enum AppRoute: Hashable {
  case transactionDetails(Transaction)
}

enum AppSheet: Identifiable, Hashable {
    case transactionDetails(Transaction)

    var id: String {
        switch self {
        case .transactionDetails(let tx): return tx.id
        }
    }
}
