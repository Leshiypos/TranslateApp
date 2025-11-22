//
//  TranslateAppApp.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI

@main
struct TranslateAppApp: App {
    var body: some Scene {
//        Просто выводим в консоль путь к папке Documents прилодения
        let _ = print(FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!.path)
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light) //MARK: Setup light theme default
        }
    }
}
