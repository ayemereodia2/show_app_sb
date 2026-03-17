//
//  StubDateFormatter.swift
//  App_SbTests
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation
@testable import App_Sb

struct StubDateFormatter: TransactionDateFormatting {
  
  func sectionTitle(for date: Date) -> String {
    "SECTION"
  }
}
