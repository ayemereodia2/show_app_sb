//
//  ExpandCollapseTextView.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import SwiftUI

struct ExpandCollapseTextView: View {
  let collapsedText: String
  let expandedText: String
  private let duration: CGFloat = 0.22
  
  @State private var isExpanded = false
  
  var body: some View {
    ZStack(alignment: .topLeading) {
      if !isExpanded {
        collapsedContent
      }
      
      if isExpanded {
        expandedContent
      }
      
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(Padding.xLarge)
    .cardStyle(cornerRadius: Radius.medium)
    .animation(.easeInOut(duration: duration), value: isExpanded)
  }
  
  private var collapsedContent: some View {
    VStack(alignment: .leading, spacing: Padding.medium) {
      ZStack(alignment: .bottomTrailing) {
        HStack(alignment: .top, spacing: Padding.medium) {
          Image(ImageConstants.imageTip.rawValue)
          Text(collapsedText)
            .textStyle()
        }
        .padding(.bottom, Padding.xSmall)
        readButton
      }
    }
  }
  
  private var expandedContent: some View {
    VStack(alignment: .leading, spacing: Padding.medium) {
      HStack(alignment: .top, spacing: Padding.medium) {
        Image(ImageConstants.imageTip.rawValue)
        VStack(alignment: .leading, spacing: Padding.medium) {
          Text(collapsedText)
            .textStyle()
          
          HStack(alignment: .bottom){
            Text(expandedText)
              .textStyle()
            readButton
          }.fixedSize(horizontal: false, vertical: true)
        }
        
      }
    }
  }
  
  var readButton: some View {
    Button {
      withAnimation(.easeInOut(duration: duration)) {
        isExpanded.toggle()
      }
    } label: {
      Text(isExpanded ? AppStrings.TransactionsDetails.less : AppStrings.TransactionsDetails.more)
        .foregroundStyle(.tint)
        .font(.subheadline.weight(.semibold))
    }
    .buttonStyle(.plain)
  }
}
