//
//  StyleViews.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

public extension View {
   func addRaisedView(with color: Color, and style: RoundedCornerStyle, cornerRadius: CGFloat) -> some View {
    modifier(RaisedViews(shadowColor: color, style: style, cornerRadius: cornerRadius))
  }
}

public extension View {
    func cardStyle(
        cornerRadius: CGFloat = 14,
        borderWidth: CGFloat = 1
    ) -> some View {
        modifier(CardStyleModifier(cornerRadius: cornerRadius, borderWidth: borderWidth))
    }
}

public extension View {
  func textStyle(font: Font = .subheadline, style: HierarchicalShapeStyle = .secondary, alignment: TextAlignment = .leading) -> some View {
    modifier(TextStyling(font: font, style: style, alignment: alignment))
  }
}
