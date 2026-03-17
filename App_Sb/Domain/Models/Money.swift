//
//  Money.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation


public struct Money: Codable, Hashable, Sendable {
    public let value: Decimal
    public let currency: String
}
