//
//  LocalJSONTransactionProvider.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public enum TransactionProviderError: Error, Equatable {
    case fileNotFound(String)
    case decodingFailed
}

public final class LocalJSONTransactionProvider: TransactionProviding {

    private let bundle: Bundle
    private let filename: String
    private let decoder: JSONDecoder

    public init(bundle: Bundle, filename: String, decoder: JSONDecoder) {
        self.bundle = bundle
        self.filename = filename
        self.decoder = decoder
    }

    public func fetchTransactions() async throws -> [Transaction] {
        guard let url = bundle.url(forResource: filename, withExtension: "json") else {
            throw TransactionProviderError.fileNotFound("\(filename).json")
        }

        let data = try Data(contentsOf: url)

        let dtoList: TransactionListDTO
        do {
            dtoList = try decoder.decode(TransactionListDTO.self, from: data)
        } catch {
            throw TransactionProviderError.decodingFailed
        }

        
        return try dtoList.transactions.map { try $0.toDomain() }
    }
}
