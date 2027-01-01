import SwiftUI
import WebKit

@main
struct TGEApp: App {
    var body: some Scene {
        WindowGroup {
            BuilderView()
                .background(Color(red: 7 / 255, green: 11 / 255, blue: 18 / 255).ignoresSafeArea())
                .preferredColorScheme(.dark)
        }
    }
}

// The whole builder is one web page bundled inside the app.
struct BuilderView: UIViewRepresentable {
    func makeCoordinator() -> LinkOpener { LinkOpener() }

    func makeUIView(context: Context) -> WKWebView {
        let web = WKWebView()
        web.uiDelegate = context.coordinator
        web.isOpaque = false
        web.backgroundColor = .clear
        if let page = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {}
}

// "Check price and stock" links open in Safari.
final class LinkOpener: NSObject, WKUIDelegate {
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                 for action: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = action.request.url { UIApplication.shared.open(url) }
        return nil
    }
}
