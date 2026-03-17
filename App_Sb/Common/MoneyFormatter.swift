//
//  MoneyFormatter.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

enum MoneyFormatter {
    static func currency(value: Decimal, currencyCode: String) -> String {
        let ns = value as NSDecimalNumber
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = currencyCode
        f.maximumFractionDigits = 2
        f.minimumFractionDigits = 2
        return f.string(from: ns) ?? "\(currencyCode) \(ns)"
    }
}
