//
//  AppNavigation.swift
//  App_Sb
//
//  Created by AYEMERE ODIA on 12/02/2026.
//

import Foundation
import SwiftUI

@Observable final class AppNavigation {
  var path = NavigationPath()
  var sheet: AppSheet? = nil
  
  func push(_ route: AppRoute) {
    path.append(route)
  }
  
  func pop() {
    guard !path.isEmpty else { return }
    path.removeLast()
  }
  
  func present(_ sheet: AppSheet) {
    self.sheet = sheet
  }
  
  func dismissSheet() {
    sheet = nil
  }
}
