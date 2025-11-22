//
//  WebView.swift
//  TranslateApp
//
//  Created by Валентин on 22.11.25.
//

import Foundation
import UIKit
import WebKit
import SwiftUI

struct WebView: UIViewRepresentable {
    
    let isLoad: (Bool) -> ()
    
    @Binding var url:String
    
    func makeUIView(context: Context) -> some UIView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        
        
        if let openURL = URL(string: url) {
            let urlComponent = URLComponents(url: openURL, resolvingAgainstBaseURL: true)
            
            let request = URLRequest(url: urlComponent?.url ?? openURL)
            webView.load(request)
        }
        return webView
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) { }
    
    func makeCoordinator() -> WebViewCoordinator {
        WebViewCoordinator { isLoad in
            self.isLoad(isLoad)
            
        }
    }
}

class WebViewCoordinator: NSObject, WKNavigationDelegate {
    let isLoad: (Bool) -> ()
    
    init(isLoad: @escaping (Bool) -> ()) {
        self.isLoad = isLoad
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        isLoad(true)
    }
}
