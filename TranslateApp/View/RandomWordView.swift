//
//  Words.swift
//  TranslateApp
//
//  Created by Валентин on 15.11.25.
//

import SwiftUI

struct RandomWordView: View {
    @State var isShowTranslate: Bool = false
    var body: some View {
        ZStack{
            VStack{
                Spacer()
                VStack(spacing: 23){
                    VStack(alignment: .leading){
                        Text("TR")
                            .font(.system(size: 12, weight: .black))
                            .padding(.bottom, 7)
                        Text("Araba")
                            .font(.system(size: 36, weight: .black))
                            .padding(.bottom, 1)
                    }
                    
                    ZStack{
                        Text("Машина sadsa asd asda sdasd asd asdasd asdasdasdasdasd")
                            .font(.system(size: 26, weight: .thin))
                            .opacity(isShowTranslate ? 1 : 0)
                        Button{
                            withAnimation{
                                isShowTranslate = true
                            }
                        } label: {
                            Text("Show translate")
                        }
                        .padding(.vertical, 12)
                        .padding(.horizontal, 60)
                        .foregroundStyle(.white)
                        .background(Color(.MAIN))
                        .clipShape(Capsule())
                        .opacity(isShowTranslate ? 0 : 1)
                        
                        
                        
                            
                    }
                }
                Spacer()
                Button{
                    withAnimation {
                        isShowTranslate = false
                    }
                    
                } label: {
                    HStack(){
                        Text("Next")
                        Image(systemName: "chevron.right")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15, height: 15)
                    }.foregroundStyle(Color(.MAIN))
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

 
