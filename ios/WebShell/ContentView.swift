import SwiftUI
import WebKit

struct WebContentView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true
        let siteFolder = Bundle.main.resourceURL!.appendingPathComponent("site", isDirectory: true)
        webView.loadFileURL(siteFolder.appendingPathComponent("index.html"), allowingReadAccessTo: siteFolder)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}
