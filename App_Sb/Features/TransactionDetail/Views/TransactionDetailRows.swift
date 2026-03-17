//
//  TransactionDetailRows.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

struct TransactionDetailRows: View {
  let heading: String
  let value: String
  
  var body: some View {
    VStack(alignment:.leading, spacing: Padding.small){
      Text(heading)
      Text(value)
    }
  }
}
