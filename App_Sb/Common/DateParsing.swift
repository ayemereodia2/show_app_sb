//
//  TransactionDateParsing.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation

public protocol DateParsing {
    func parse(_ value: String) -> Date?
}

public protocol TransactionDateFormatting {
    func sectionTitle(for date: Date) -> String
}

nonisolated
public struct ISOPostedDateParser: DateParsing {

  private let formatter: DateFormatter
  
  public init(timeZone: TimeZone = TimeZone(secondsFromGMT: 0) ?? .current) {
    let df = DateFormatter()
    df.calendar = Calendar(identifier: .iso8601)
    df.locale = Locale(identifier: "en_US_POSIX")
    df.timeZone = timeZone
    df.dateFormat = "yyyy-MM-dd"
    self.formatter = df
  }
  
  public func parse(_ value: String) -> Date? {
    formatter.date(from: value)
  }
}

nonisolated
public struct TransactionSectionDateFormatter: TransactionDateFormatting {
  
  private let locale: Locale
  private let timeZone: TimeZone
  
  public init(
    locale: Locale = .current,
    timeZone: TimeZone = .current
  ) {
    self.locale = locale
    self.timeZone = timeZone
  }
  
  public func sectionTitle(for date: Date) -> String {
    date.formatted(
      .dateTime
        .weekday(.abbreviated)
        .day(.twoDigits)
        .month(.abbreviated)
        .year()
      
    )
  }
}

