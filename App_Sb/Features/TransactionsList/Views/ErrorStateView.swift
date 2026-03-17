//
//  ErrorStateView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

struct ErrorStateView: View {
    let title: String
    let message: String
    let retryTitle: String
    let onRetry: () -> Void

    var body: some View {
      VStack(spacing: Padding.large) {
            Text(title).font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button(retryTitle, action: onRetry)
                .buttonStyle(.borderedProminent)
        }
        .padding(Padding.wide)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
  ErrorStateView(title: "", message: "", retryTitle: "", onRetry: {})
}
