//
//  View.swift
//  TranslateApp
//
//  Created by Валентин on 19.11.25.
//

import SwiftUI

//MARK: экстеншин для опредео=ления размера экрана
extension View{
    func screenSize() -> CGSize{
        guard let window = UIApplication.shared.connectedScenes.first as? UIWindowScene else { return .zero }
        return window.screen.bounds.size
    }
}
