import Foundation

extension Foundation.Bundle {
    static let module: Bundle = {
        let mainPath = Bundle.main.bundleURL.appendingPathComponent("swift-crypto_CryptoBoringWrapper.bundle").path
        let buildPath = "/Users/brucele16o8/Library/CloudStorage/OneDrive-Personal/Study - IT/IOS Developer/Kodeco 18-11-2023/Books/08. Modern Concurrency in Swift - Working/00-book-server/.build/arm64-apple-macosx/debug/swift-crypto_CryptoBoringWrapper.bundle"

        let preferredBundle = Bundle(path: mainPath)

        guard let bundle = preferredBundle ?? Bundle(path: buildPath) else {
            // Users can write a function called fatalError themselves, we should be resilient against that.
            Swift.fatalError("could not load resource bundle: from \(mainPath) or \(buildPath)")
        }

        return bundle
    }()
}