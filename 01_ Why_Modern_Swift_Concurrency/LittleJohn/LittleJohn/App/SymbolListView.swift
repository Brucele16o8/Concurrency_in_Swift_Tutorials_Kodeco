//
//  ContentView.swift
//  LittleJohn
//
//  Created by Tung Le on 6/8/2025.
//

import SwiftUI

struct SymbolListView: View {
  let model: LittleJohnModel
  /// The list of stocks available on the server.
  @State var symbols: [String] = []
  /// The currently selected stocks.
  @State var selected: Set<String> = []
  /// Description of the latest error to display to the user.
  @State var lastErrorMessage = "" {
    didSet { isDisplayingError = true }
  }
  @State var isDisplayingError = false
  @State var isDisplayingTicker = false
  
  var body: some View {
    NavigationStack {
      // The list of stock symbols
      List {
        
      }
    }
  }
}

#Preview {
  SymbolListView()
}
