//
//  EmptyStateView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

struct EmptyStateView: View {
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: Padding.large) {
            Text(title)
            .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(Padding.wide)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
  EmptyStateView(title: "", message: "")
}
