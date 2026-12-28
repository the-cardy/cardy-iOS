//
//  LegalWebView.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI
import WebKit

struct LegalWebView: View {
    let page: ExternalURLHandler.LegalPage

    @State private var loadAttempt = 0
    @State private var loadFailed = false

    var body: some View {
        WebContent(url: page.url, loadFailed: $loadFailed)
            .id(loadAttempt)
            .overlay {
                if loadFailed {
                    ContentUnavailableView {
                        Text("페이지를 불러오지 못했어요")
                    } actions: {
                        Button("다시 시도") {
                            loadFailed = false
                            loadAttempt += 1
                        }
                    }
                    .background(CardyColor.Background.default)
                }
            }
            .modifier(TopNavigationBar(title: page.title))
    }

    private struct WebContent: UIViewRepresentable {
        let url: URL
        @Binding var loadFailed: Bool

        func makeCoordinator() -> WebNavigationDelegate {
            WebNavigationDelegate(loadFailed: $loadFailed)
        }

        func makeUIView(context: Context) -> WKWebView {
            let webView = WKWebView()
            webView.navigationDelegate = context.coordinator
            webView.load(URLRequest(url: url))
            return webView
        }

        func updateUIView(_ webView: WKWebView, context: Context) {}
    }

    private final class WebNavigationDelegate: NSObject, WKNavigationDelegate {
        @Binding var loadFailed: Bool

        init(loadFailed: Binding<Bool>) {
            _loadFailed = loadFailed
        }

        func webView(
            _ webView: WKWebView,
            didFailProvisionalNavigation navigation: WKNavigation!,
            withError error: Error
        ) {
            loadFailed = (error as NSError).code != NSURLErrorCancelled
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            loadFailed = (error as NSError).code != NSURLErrorCancelled
        }
    }
}
