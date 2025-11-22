//
//  ListView.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI
import RealmSwift

struct ListView: View {
    @State var serchText: String = ""
   
    @EnvironmentObject var listViewModel: ListViewModel
    @ObservedResults(WordItem.self) var wordItems
    
    var body: some View {
        ZStack(alignment: Alignment(horizontal: .trailing, vertical: .bottom)){
            ScrollView(.vertical, showsIndicators: false){
                VStack(spacing: 25){
                    //search
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .frame(width: 15, height: 15)
                            .foregroundStyle(.GRAY_1)
                        
                        TextField("Search",text: $serchText)
                    }
                    .frame(maxWidth:.infinity)
                    .padding(.vertical, 16)
                    .padding(.horizontal, 20)
                    .background(Color(.GRAY))
                    .cornerRadius(10)
                    
                    //Cards
                    VStack(spacing: 20){
                        ForEach(wordItems, id: \.id){item in
                            CardItem(cardItem: item){
                                $wordItems.remove(item)
                            }
                        }
      
                        
                    }
                }
                .padding(.horizontal, 15)
            }
            ButtonAdd{
                listViewModel.isShowAddView.toggle()
            }
        }
    }
}
struct CardItem: View{
    @State var offsetX: CGFloat = .zero
    @State var isDescritpionShowing: Bool = false
    var cardItem: WordItem
    
    var onDelete: () -> ()
    var body: some View{
        
        ZStack(alignment: .trailing){
            deleteButton()
            VStack(alignment: .leading, spacing: 10) {
                VStack(alignment: .leading, spacing: 1){
                    Text(cardItem.location)
                        .font(.system(size: 12, weight: .black))
                        .padding(.bottom, 7)
                    Text(cardItem.mainWord)
                        .font(.system(size: 18, weight: .black))
                        .padding(.bottom, 1)
                    Text(cardItem.wordTranslate)
                        .font(.system(size: 18, weight: .light))
                }
                
                
                if cardItem.wordDescrition.count > 0, isDescritpionShowing{
                    Divider()
                    VStack(alignment: .leading){
                        Text("Примечание")
                            .font(.system(size: 12, weight: .black))
                            .foregroundStyle(Color(.GRAY_1))
                            .padding(.bottom, 2)
                        Text(cardItem.wordDescrition)
                    }
                }
   
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
            .background(Color(.GRAY))
            .cornerRadius(10)
            .offset(x: offsetX)
            .gesture( //Жeсты - отслеживаем и изменяем offset
                DragGesture()
                    .onChanged{ value in
                        if value.translation.width < 0 {
                            offsetX = value.translation.width
                        }
                        
                    }
                    .onEnded{ value in
                        withAnimation {
                            // creenSize() - это экстеншен View
                            if screenSize().width * 0.6 < -value.translation.width {
                                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                                
                                offsetX = -screenSize().width
                                onDelete()
                            } else {
                                offsetX = .zero
                            }
                            
                            
                        }
                    }
            )
            .onTapGesture {
                withAnimation{
                    isDescritpionShowing.toggle()
                }
            }
            
            
        }
        
    }
    
    @ViewBuilder
    func deleteButton() -> some View {
        Image(systemName: "xmark")
            .resizable()
            .frame(width: 10, height: 10)
            .offset(x: 30)
            .offset(x: offsetX * 0.5)
            .scaleEffect(CGSize(width: 0.1 * -offsetX * 0.08, height: 0.1 * -offsetX * 0.08))
        
    }
}



#Preview {
    ContentView()
}
