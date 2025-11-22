//
//  ButtonAdd.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI

struct ButtonAdd: View {
    let action: () -> Void
    var body: some View {
        Button(action: action, label: {
            VStack{
                Image(systemName:"plus")
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color(.MAIN))
                    .clipShape(Circle())
                    
            }
        }).offset(x: -20, y: -20)
    }
}

