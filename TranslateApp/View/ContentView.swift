//
//  ContentView.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI

struct ContentView: View {
    
    @State var selection: Int = 1

    @ObservedObject var listViewModel =  ListViewModel()
    @ObservedObject var linksViewModel =  LinksViewModel()
    
    init(){
        UITabBar.appearance().shadowImage = UIImage()
        UITabBar.appearance().backgroundImage = UIImage()
        UITabBar.appearance().backgroundColor = UIColor.white
    }
    
    var body: some View {
        ZStack{
            TabView(selection: $selection){
                ListView()
                    .environmentObject(listViewModel)
                    .tag(1)
                    .tabItem {
                        VStack
                        {
                            Image(systemName: "list.bullet")
                            Text("List")
                        }
                    }
                RandomWordView()
                    .padding(.horizontal, 15)
                    .padding(.bottom, 20)
                    .tag(2)
                    .tabItem {
                        Image(systemName: "characters.uppercase")
                        Text("Words")
                    }
                LinksView()
                    .environmentObject(linksViewModel)
                    .padding(.horizontal, 15)
                    .tag(3)
                    .tabItem {
                        Image(systemName: "link")
                        Text("Links")
                    }
            }
            
            if listViewModel.isShowAddView {
                AddNewWordView()
                    .environmentObject(listViewModel)
            }
            
            if linksViewModel.isShowAddLinkView {
                AddNewLinkView()
                    .environmentObject(linksViewModel)
            }
        }
        
    }
}

#Preview {
    ContentView()
}
