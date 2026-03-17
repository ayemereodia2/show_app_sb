//
//  TransactionListDTO.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public struct TransactionListDTO: nonisolated Decodable {
    public let transactions: [TransactionDTO]
}
