//
//  RaisedViews.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

public struct RaisedViews: ViewModifier {
  let shadowColor: Color
  let style: RoundedCornerStyle
  let cornerRadius: CGFloat
  
  public func body(content: Content) -> some View {
    content
      .background(
        RoundedRectangle(cornerRadius: cornerRadius, style: style)
          .fill(shadowColor)
    )
  }
}

public struct CardStyleModifier: ViewModifier {
    let cornerRadius: CGFloat
    let borderWidth: CGFloat

    public func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color(.appPrimary))
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Color(.separator), lineWidth: borderWidth)
            )
    }
}
