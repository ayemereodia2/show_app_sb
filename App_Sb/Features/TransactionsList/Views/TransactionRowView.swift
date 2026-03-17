//
//  TransactionRowView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import SwiftUI
struct TransactionRowView: View {
    let viewModel: TransactionRowViewModel

    var body: some View {
      HStack(spacing: Padding.large) {
        IconBadge(type: viewModel.transactionType)

        VStack(alignment: .leading, spacing: Padding.small) {
          Text(viewModel.primaryText)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .limitScalingTo(.k135Percent)

          Text(viewModel.secondaryText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .limitScalingTo(.k135Percent)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: Padding.small) {
              Text(viewModel.amountText)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.primary)
              
                Text(viewModel.maskedCardNumber)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

          Image(systemName: ImageConstants.chevronRight.rawValue)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .contentShape(Rectangle())
        .padding(.vertical, Padding.medium)
    }
}

class TransactionRowViewModel {
  private let transaction: Transaction
  
  init(transaction: Transaction) {
    self.transaction = transaction
  }
  
  var primaryText: String {
      transaction.merchantName
  }

   var secondaryText: String {
    guard let description = transaction.description else { return "" }
       return description
  }

  var amountText: String {
      MoneyFormatter.currency(value: transaction.amount.value, currencyCode: transaction.amount.currency)
  }
  
  var transactionType: TransactionType {
    transaction.type
  }
  
  var maskedCardNumber: String {
    transaction.maskedCardNumber
  }
}


private struct IconBadge: View {
    let type: TransactionType
    private let width: CGFloat = 40.0
    private let height: CGFloat = 40.0

    var body: some View {
        ZStack {
          RoundedRectangle(cornerRadius: Radius.large, style: .continuous)
            .fill(type == .credit ? Color.creditPrimary : Color.debitPrimary)

          Image(type == .credit ? ImageConstants.credit.rawValue : ImageConstants.debit.rawValue)
                .renderingMode(.template)
                .foregroundStyle(type == .credit ? .creditSecondary : .appSecondary)
        }
        .frame(width: width, height: height)
    }
}



#Preview {
  let t2 = Transaction(
      id: "2",
      type: .debit,
      merchantName: "Mb - Cash Advance To - 1785",
      description: "Payment",
      amount: Money(value: 200.20, currency: "CAD"),
      postedDate: Date.now,
      fromAccount: "Visa",
      fromCardNumber: "4537350001688004"
  )
  TransactionRowView(viewModel: .init(transaction: t2))
}
