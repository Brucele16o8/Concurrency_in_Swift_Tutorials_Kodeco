//
//  LittleJohnApp.swift
//  LittleJohn
//
//  Created by Tung Le on 6/8/2025.
//

import SwiftUI

@main
struct LittleJohnApp: App {
    var body: some Scene {
        WindowGroup {
          SymbolListView(model: LittleJohnModel())
        }
    }
}
