//
//  DynamicTypeSizeModifier.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import SwiftUI

public struct DynamicTypeSizeModifier: ViewModifier {
  let maxSize: TextScalePercentage
  
  public func body(content: Content) -> some View {
    content
      .dynamicTypeSize(.large ... maxSize.dynamicTypeSize)
  }
}

public enum TextScalePercentage: Int {
  case k100Percent
  case k110Percent
  case k120Percent
  case k135Percent
  
  var dynamicTypeSize: DynamicTypeSize {
    switch self {
    case .k100Percent:
        .large
    case .k110Percent:
        .xLarge
    case .k120Percent:
        .xxLarge
    case .k135Percent:
        .xxxLarge
    }
  }
}
