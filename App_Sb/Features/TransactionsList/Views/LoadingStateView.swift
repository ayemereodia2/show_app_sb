//
//  LoadingStateView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

struct LoadingStateView: View {
    var body: some View {
      ProgressView(AppStrings.TransactionsList.loading)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    LoadingStateView()
}
