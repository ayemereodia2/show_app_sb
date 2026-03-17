//
//  AmountDTO.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public struct AmountDTO: Decodable {
    public let value: Decimal
    public let currency: String
}
