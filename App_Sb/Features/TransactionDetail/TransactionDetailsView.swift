//
//  TransactionDetailsView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

struct TransactionDetailsView: View {
  @State var viewModel: TransactionDetailsViewModel
  @Environment(AppNavigation.self) private var coordinator

  var body: some View {
    ScrollView(.vertical) {
      VStack {
        topView
        .padding(.top, Padding.large)
        midView
        bottomView
          .padding(.bottom, Padding.wide)
      }
      .padding(Padding.large)
      .navigationTitle(viewModel.viewTitle)
      .navigationBarTitleDisplayMode(.inline)
      .cardStyle(cornerRadius: Radius.xLarge)
    }
  }
  
  var topView: some View {
    VStack(alignment: .center) {
      Image(viewModel.topImage)
      Text(viewModel.transactionType)
    }
  }
  
  var midView: some View {
    VStack(spacing: Padding.xxLarge) {
      TransactionDetailRows(heading: viewModel.fromHeading, value: viewModel.senderName)
        .frame(maxWidth: .infinity, alignment: .leading)
      Divider()
      TransactionDetailRows(heading: viewModel.amountHeading, value:viewModel.amountFormatted)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .padding([.bottom,.top], Margin.large)
    
  }
  
  var bottomView: some View {
    VStack {
      ExpandCollapseTextView(
        collapsedText: viewModel.firstCollapsedText,
        expandedText: viewModel.secondCollapsedText
      )
      .padding(.bottom, Margin.large)
      
      CustomButton(title: viewModel.buttonTitle) {
        coordinator.pop()
      }
    }
  }
}

