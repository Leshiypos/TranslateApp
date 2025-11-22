//
//  LinksView.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI

struct LinksView: View {
    
    @EnvironmentObject var linksViewModel: LinksViewModel
    
    var body: some View {
        ZStack(alignment: Alignment(horizontal: .trailing, vertical: .bottom)){
            ScrollView(.vertical, showsIndicators: false){
                VStack (spacing: 10){
                    LinkItem()
                    LinkItem()
                    LinkItem()
                    LinkItem()
                    LinkItem()
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            ButtonAdd{
                linksViewModel.isShowAddLinkView.toggle()
            }
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

struct LinkItem: View {
    var body: some View {
        HStack{
            HStack(alignment: .center, spacing: 15){
                Image(systemName: "link")
                    .foregroundStyle(Color(.GRAY_1))
                    .font(.system(size: 14))
                Text("Еще текст")
            }
            Spacer()
            Button {
                //
            } label: {
                Image(systemName: "xmark")
                    .foregroundStyle(.black)
            }
        }
        .padding(20)
        .background(Color(.GRAY))
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .onTapGesture {
            print("tap")
        }
    }
}

#Preview {
    ContentView()
}
