//
//  LittleJohnModel.swift
//  LittleJohn
//
//  Created by Tung Le on 7/8/2025.
//

import Foundation

/// Easily throw generic errors with a text description.
extension String: Error { }

/// The app model that communicates with the server.
@MainActor
class LittleJohnModel: ObservableObject {
  @Published private(set) var tickerSymbols: [Stock] = []
  
  /// Start live updates for the provided stock symbols.
  func startTicker(_ selectedSymbols: [String]) async throws {
    guard let url = URL(string: "http://localhost:8080/littlejohn/ticker?\(selectedSymbols.joined(separator: ","))") else {
      throw "The URL could not be created."
    }
    let (stream, response) = try await liveURLSession.bytes(from: url)
    guard (response as? HTTPURLResponse?.statusCode == 200 else {
      throw "The server response with an error."
    }
  }
}


/// A URL session that lets requests run indefinitely so we can receive live updates from server.
