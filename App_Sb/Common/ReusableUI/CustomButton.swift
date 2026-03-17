//
//  CustomButton.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 13/02/2026.
//

import SwiftUI

public struct CustomButton: View {
  let title: String
  let foreColor: Color
  let backColor: Color
  let cornerRadius: CGFloat
  let weight: Font.Weight
  var action: (() -> Void)?
  
  init(
    title: String,
    foreColor: Color = .appPrimary,
    backColor: Color = .appSecondary,
    cornerRadius: CGFloat = 6.0,
    weight: Font.Weight = .bold,
    action: (() -> Void)? = nil) {
      
    self.title = title
    self.foreColor = foreColor
    self.backColor = backColor
    self.cornerRadius = cornerRadius
    self.weight = weight
    self.action = action
  }
  
  public var body: some View {
    Button {
      action?()
    }label: {
      Text(title)
        .fontWeight(weight)
        .foregroundStyle(foreColor)
        .padding()
        .frame(maxWidth: .infinity)
        .background(
          RoundedRectangle(cornerRadius: cornerRadius)
            .fill(backColor)
        )
    }
    
  }
}
