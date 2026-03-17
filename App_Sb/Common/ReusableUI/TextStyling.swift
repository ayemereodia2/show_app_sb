//
//  TextStyling.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import SwiftUI

struct TextStyling: ViewModifier {
  let font: Font
  let style: HierarchicalShapeStyle
  let alignment: TextAlignment
  
  func body(content: Content) -> some View {
    content
      .font(font)
      .foregroundStyle(style)
      .multilineTextAlignment(alignment)
      .fixedSize(horizontal: false, vertical: true)
  }
}
