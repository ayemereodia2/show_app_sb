//
//  TextScaling.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 14/02/2026.
//

import SwiftUI
extension View {
  public func limitScalingTo(_ size: TextScalePercentage) -> some View {
    modifier(DynamicTypeSizeModifier(maxSize: size))
  }
}
