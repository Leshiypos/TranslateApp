//
//  AddNewLinkView.swift
//  TranslateApp
//
//  Created by Валентин on 19.11.25.
//

import SwiftUI

struct AddNewLinkView: View {
    @State var linkTitle = ""
    @State var link = ""
    @EnvironmentObject var linksViewModel: LinksViewModel
    
    var body: some View {
        VStack {
            HStack{
                Spacer()
                Text("New Link")
                    .font(.system(size: 20, weight: .black))
                    .padding(.leading, 16)
                Spacer()
                Button {
                    linksViewModel.isShowAddLinkView = false
                } label: {
                    Image(systemName: "xmark")
                        .resizable()
                        .frame(width: 15, height: 15)
                        .foregroundStyle(.black)
                }

            }
            VStack(alignment: .leading) {
                TextField("Title", text: $linkTitle)
                    .padding(.vertical, 13)
                    .padding(.horizontal, 23)
                    .background(.GRAY)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                TextField("Link", text: $link)
                    .padding(.vertical, 13)
                    .padding(.horizontal, 23)
                    .background(.GRAY)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            
            Spacer()
            Button{
                withAnimation{
                    //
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
            
            
        }
        .ignoresSafeArea(.all)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(15)
        .background(.white)
        
    }
}

#Preview {
    AddNewLinkView()
}
