//
//  AddNewWordView.swift
//  TranslateApp
//
//  Created by Валентин on 16.11.25.
//

import SwiftUI
import RealmSwift

struct AddNewWordView: View {
    @State var newWord = ""
    @State var wordTranslate = ""
    @State var wordDescription = ""
    @State var isAlertShown: Bool = false
    @EnvironmentObject var listViewModel: ListViewModel
    @ObservedResults(WordItem.self) var wordItems
    
    var body: some View {
        VStack {
            HStack{
                Spacer()
                Text("New word")
                    .font(.system(size: 20, weight: .black))
                    .padding(.leading, 16)
                Spacer()
                Button {
                    listViewModel.isShowAddView = false
                } label: {
                    Image(systemName: "xmark")
                        .resizable()
                        .frame(width: 15, height: 15)
                        .foregroundStyle(.black)
                }

            }
            VStack(alignment: .leading) {
                Text("TR")
                TextField("Word", text: $newWord)
                    .padding(.vertical, 13)
                    .padding(.horizontal, 23)
                    .background(.GRAY)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                TextField("Translate", text: $wordTranslate)
                    .padding(.vertical, 13)
                    .padding(.horizontal, 23)
                    .background(.GRAY)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            VStack(alignment: .leading){
                Text("Description")
                    .font(.system(size: 14, weight: .black))
                    .padding(.leading, 23)
                HStack{
                    //UIText
                    TextEditor(text: $wordDescription)
                        .frame(height: 90)
                        .colorMultiply(.GRAY)
                        .autocorrectionDisabled()
                }
                .padding(.vertical, 13)
                .padding(.horizontal, 23)
                .background(.GRAY)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                
            }
            .padding(.top, 23)
            
            Spacer()
            Button{
                if newWord.isEmpty, wordTranslate.isEmpty{
                    isAlertShown = true
                } else {
                    let word = WordItem()
                    word.mainWord = newWord
                    word.wordTranslate = wordTranslate
                    word.wordDescrition = wordDescription
                    $wordItems.append(word)
                    withAnimation {
                        listViewModel.isShowAddView.toggle()
                    }
                }
            } label: {
                Text("Save")
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 60)
            .frame(maxWidth: .infinity)
            .foregroundStyle(.white)
            .background(Color(.MAIN))
            .clipShape(Capsule())
            .alert("Is empty field", isPresented: $isAlertShown, actions: {})
            
            
        }
        .ignoresSafeArea(.all)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(15)
        .background(.white)
        
    }
}

#Preview {
    AddNewWordView()
}
